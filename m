From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux_zen: Kernel panic
Date: Fri, 13 Nov 2026 16:58:11 +0000
Message-ID: <587387.c6859472302@nixpkgs.nixlore.dev>
In-Reply-To: <587387@nixpkgs.nixlore.dev>
References: <587387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587387#issuecomment-6859472302
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> updated my flake lock file to the latest head of **nixos-unstable**

The fix is still not in `nixos-unstable`:

https://github.com/user-attachments/assets/0c716556-a5a4-486e-b54d-68cfd47e7ad6

 Until it reaches the channel ([track here](https://nixpkgs-tracker.ocfox.me/?pr=586820)), you and the others affected can use the following module:
```nix
{
  pkgs,
  ...
}:
{
  boot.kernelPackages = pkgs.linux_zen_custom-packages;

  nixpkgs.overlays = [
    (final: prev: {
      linux_zen_custom =
        let
          version = "7.3.4";
          hash = "sha256-k1tbY69qU0RRlX5xY+GwH548meeIQ9r3HBnX1ByFT+w=";
          modDirVersion = "${version}-zen2";
        in
        prev.linux_zen.override {
          argsOverride = {
            inherit
              version
              modDirVersion
              ;

            src = final.fetchFromGitHub {
              owner = "zen-kernel";
              repo = "zen-kernel";
              rev = "v${modDirVersion}";
              inherit hash;
            };
          };
        };

      linux_zen_custom-packages = final.linuxPackagesFor final.linux_zen_custom;
    })
  ];
}
```
Note that the hash may differ depending on your `prev.linux_zen`.
