From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch-ebpf: fails to build against kernel 6.19.2
Date: Mon, 23 Feb 2026 19:48:59 +0000
Message-ID: <492766.c3946950060@nixpkgs.nixlore.dev>
In-Reply-To: <492766@nixpkgs.nixlore.dev>
References: <492766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492766#issuecomment-3946950060
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel is not rebuilt here, but the modules are. That is, if I am interpreting the output correctly:
```
❯ nix path-info --sigs -r .#nixosConfigurations.vm.config.system.build.vm | grep '6.19'       
/nix/store/nprhc2bb51hrramkfyx33h01nz76v1va-strace-6.19                                                         	cache.nixos.org-1:dMNfpTjfj4Fm6FrQCjKlyDdzwD/Cm0wPRRJ4wiJoSGRU0+fZz0RHOD8DRL96pIkWR+A22hr6eURFaP033e7NBQ==
/nix/store/yg6033pmmbf7va71j62nifb5qdwn1l9l-strace-6.19-man                                                     	cache.nixos.org-1:rTCCTR4Kb2QbkoQtchIA36aAnU41JoXeAHPOIprkuEyW/ItDTzKT2Ok8KtJCCm8ZuI+1JP4G1ozPhpHcg1zWBA==
/nix/store/yb0zzbmq11fsmv0yrzflg959lpayydjj-opensnitch_ebpf-1.8.0-6.19.2                                        	ultimate
/nix/store/m83dw755nsa6fmlcn9kz864cl5x1sbqf-linux-6.19.2                                                        	cache.nixos.org-1:1Akl+ZS+aDyItXZgnJSW+F6KBZbl9U0Ur8ajYJavA4tVq7T6GEy49UpueFpth6IR6V4xt/WCQKgYKeOkwAmSBA==
/nix/store/q34apff4n1px42lnmphdjy3izrrflfv3-initrd-linux-6.19.2                                                 	ultimate
/nix/store/r6kl2yqim5pxfkzz6r70bs2aiasc2xf5-linux-6.19.2-modules                                                	cache.nixos.org-1:jtNMZXn6UqHOzkKDWQOca8/ZIhLVuYdbGMPPxads1E+uVR9U44ccVWE7RwZT4txwlm+3nSSEpHJnmy5nqPh4Dw==
/nix/store/rzc0c1ayh5acqdzk4x3av9lw4n5kwb6v-linux-6.19.2-modules                                                	ultimate
```
To get that output, I stuck that patch into a flake.

 flake code
```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  outputs =
    { nixpkgs, ... }:
    {

      nixosConfigurations.vm = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          (
            { pkgs, lib, ... }:
            {
              services.opensnitch.enable = true;
              boot.kernelPackages = lib.mkForce (
                pkgs.linuxPackages_latest.extend (
                  lfinal: lprev: {
                    opensnitch-ebpf = lprev.opensnitch-ebpf.overrideAttrs (old: {
                      patches = (old.patches or [ ]) ++ [ ./fix-ebpf-6-19.patch ];
                      patchFlags = [ "-p2" ];
                      makeFlags = (old.makeFlags or [ ]) ++ [
                        "KERNEL_VER=${lprev.kernel.version}"
                      ];
                    });
                  }
                )
              );
            }
          )
          {
            # Stub options
            fileSystems."/".device = "/dev/sda";
            boot.loader.grub.devices = [ "/" ];

            system.stateVersion = "24.05";
          }
        ];
      };
    };
}

```
