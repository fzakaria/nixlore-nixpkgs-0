From: "zackw" <zackw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: extra-utils (part of boot/stage-1) with xfs root partition
Date: Wed, 10 Sep 2025 20:42:54 +0000
Message-ID: <441269.c3276439665@nixpkgs.nixlore.dev>
In-Reply-To: <441269@nixpkgs.nixlore.dev>
References: <441269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441269#issuecomment-3276439665
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You always want to use nixos-25.05 as release-* is the equivalent of master to to nixos-unstable

Thanks. This needs to be documented much more prominently.  release-* *looks like* the name of a release branch, it's an easy mistake to make.

> I cannot reproduce this locally with nixos-25.05 nor with release-25.05

I see the exact same failure here even after switching the flake input to nixos-25.05 and clearing out and verifying my local store.  Here is a step-by-step procedure.
```
$ nix store gc
1601 store paths deleted, 7058.15 MiB freed
$ nix store verify --all
path '/nix/store/y2zh06pccwcvz43xwgd8mr8pbqflkqww-nss-cacert-3.107' is untrusted
$ ls -dl /nix/store/*extra-utils*
ls: cannot access '/nix/store/*extra-utils*': No such file or directory
$ rm flake.lock
$ cat flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
  };
  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations.demo = nixpkgs.lib.nixosSystem {
      modules = [{
        system.stateVersion = "25.05";
        nix.registry.nixpkgs.flake = nixpkgs;
        nixpkgs.hostPlatform = "x86_64-linux";
        boot.loader.grub.device = "nodev";

        fileSystems."/" = {
          device = "/dev/sda1";
          fsType = "xfs";
        };
      }];
    };
  };
}
$ nix build "path:${PWD}#nixosConfigurations.demo.config.system.build.toplevel"
warning: creating lock file '[REDACTED]/flake.lock':
• Added input 'nixpkgs':
    'github:nixos/nixpkgs/d179d77c139e0a3f5c416477f7747e9d6b7ec315' (2025-09-09)
error: builder for '/nix/store/7n9rlgkdwqp7492f79qnh6kvjhzq2jdy-extra-utils.drv' failed with exit code 1;
       last 25 log lines:
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libmount.so.1...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcrypto.so.3...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libpam.so.0...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libseccomp.so.2...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libm.so.6...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libattr.so.1...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libdl.so.2...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libpthread.so.0...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libaudit.so.1...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcap-ng.so.0...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libresolv.so.2...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libdevmapper.so.1.02...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libudev.so.1...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libext2fs.so.2...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libcom_err.so.2...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libuuid.so.1...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libe2p.so.2...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libzstd.so.1...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/liblzma.so.5...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libsystemd.so.0...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/libaio.so.1...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/librt.so.1...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/liburcu.so.8...
       > patching /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/lib/liburcu-common.so.8...
       > testing patched programs...
       For full logs, run 'nix log /nix/store/7n9rlgkdwqp7492f79qnh6kvjhzq2jdy-extra-utils.drv'.
error: 1 dependencies of derivation '/nix/store/287s3njfy5298v4hnwjrcv4ad8hi68jr-stage-1-init.sh.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wdr7fw9p446dqf00bqrf1db48k0x9x38-link-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7w67minhk9mpb8graf7qjh30ar02w7ks-udev-rules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1dmhb0a271y7153ad95cdjn9sk381m6x-initrd-linux-6.12.45.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9bwvcvfzqmnzcg2ypmrnylanl0pj4isc-closure-info.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3mb21gi209p0pqjg6g7ahbjlrxj7pmrr-boot.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xwxq3f7bc80923gpcxdr593nnqkgq6s3-nixos-system-nixos-25.05.20250909.d179d77.drv' failed to build

$ head -n1 /nix/store/xg844kk2mgkhbnzsj8zp1ng70nbb0sx6-xfsprogs-6.13.0-bin/bin/fsck.xfs \
           /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs
==> /nix/store/xg844kk2mgkhbnzsj8zp1ng70nbb0sx6-xfsprogs-6.13.0-bin/bin/fsck.xfs <==
#!/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/sh -f

==> /nix/store/b438x0wbpnf0z3imr7cfklfmcyrpd1sm-extra-utils/bin/fsck.xfs <==
#!/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bash-5.2p37/bin/sh -f
```
In case it helps, I'm attaching the flake.lock that that "nix build" command generated.

[flake.lock](https://github.com/user-attachments/files/22262907/flake.lock.txt)
