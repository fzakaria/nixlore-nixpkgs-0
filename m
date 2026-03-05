From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security review team
Date: Thu, 05 Mar 2026 13:34:42 +0000
Message-ID: <494349.c4005099033@nixpkgs.nixlore.dev>
In-Reply-To: <494349@nixpkgs.nixlore.dev>
References: <494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494349#issuecomment-4005099033
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package inclusion criteria

In order to determine which packages to maintain, we needed to come up with some criteria for selecting packages. `pkgs/README.md` already mentions "security-critical" packages, however there are no strict criteria there, and the packages that are mentioned are way too active for us to be able to earnestly review. We decided to come up with our own criterion:

> **everything that runs as root, or more privileged, on a minimal NixOS system**

We also took the liberty to include some other packages we deem to be often-used and security-critical.

### List of packages

#### Kernel

* `linux`

#### Boot stage 1

* `busybox`
* `util-linux`

#### Boot stage 2

* `acl`
* `audit`
* `bash`
* `coreutils`
* `glibc`
* `openresolv`
* `shadow`
* `sqlite`
* `systemd`

#### Activation script

* `findutils`
* `gnugrep`
* `kmod`
* `perl`

#### Systemd services with User=root

* `attr`
* `boehm-gc`
* `iptables`
* `libcap-ng`
* `libsodium`
* `logrotate`
* `nix`
* `zlib`

#### Other important packages

* `cacert`
* `curl`
* `gcc`
* `git`
* `llvm`
* `openssh`
* `openssl`
* `rsync`

**Appendix: how we got the packages which match the criterion**
First, in the Nix repl we set up a minimal NixOS system:
```
nix-repl> n = nixos { fileSystems."/".fsType = "tmpfs"; boot.loader.systemd-boot.enable = true; }
```
#### Stage1
```
nix-repl> :b n.config.system.build.bootStage1
```
Then look at `nix-store -qR` of the resulting path

#### Stage2
```
nix-repl> :b n.config.system.build.bootStage2
```
Then look at `nix-store -qR` of the resulting path

#### Activation script
```
nix-repl> :b n.config.system.build.toplevel
```
Then look at `nix-store -qR` of the resulting path

#### Systemd services
```
nix-repl> # Get the ExecStart of all systemd services which run as root
nix-repl> lib.pipe n.config.systemd.services [
  lib.attrValues
  (lib.filter (
	service: service.serviceConfig.User or "root" == "root" && service.serviceConfig ? ExecStart
  ))
  (lib.map (service: toString service.serviceConfig.ExecStart))
  (lib.concatMap (lib.splitString " "))
  (lib.filter (s: !isNull (builtins.match "@?/nix/store.*" s)))
  builtins.toString
]

@/nix/store/2g1y7502flr9rs8j9yzc4dlsidan9vnb-audit-disable
/nix/store/583p5x4ywdkkfz4s94ddyixz7v77msya-util-linux-2.41-bin/bin/agetty
/nix/store/0i9d6qp8zyfac5bj18lgagw1mnnrpk7c-shadow-4.17.4/bin/login
/nix/store/583p5x4ywdkkfz4s94ddyixz7v77msya-util-linux-2.41-bin/bin/agetty
/nix/store/0i9d6qp8zyfac5bj18lgagw1mnnrpk7c-shadow-4.17.4/bin/login
/nix/store/583p5x4ywdkkfz4s94ddyixz7v77msya-util-linux-2.41-bin/bin/agetty
/nix/store/0i9d6qp8zyfac5bj18lgagw1mnnrpk7c-shadow-4.17.4/bin/login
/nix/store/82mrggc81v7b4a2h4pakj9q1k6cz6463-unit-script-container_-start/bin/container_-start
@/nix/store/ijvv8rgm5vjv9pym6a9dz8dwzq66h53l-firewall-start/bin/firewall-start
/nix/store/cbhwyn6vfgdlihk1dgydw97x77z6x68l-make-initrd-ng-0.1.0/bin/make-initrd-ng
/nix/store/zjq9f53q5vaxjnq3x7ym5hs0zgbfkay7-shutdown-ramfs-contents.json
/nix/store/z6zz8shh23ma6l8zxa3algpq4xlahxxl-getty
/nix/store/mjm9pa7i3iqhiafsxs7sg0bxvbx546gc-logrotate-3.22.0/bin/logrotate
/nix/store/9zng67f61haxg6nv6zbcv8snirmcjiw2-logrotate.conf
/nix/store/mjm9pa7i3iqhiafsxs7sg0bxvbx546gc-logrotate-3.22.0/sbin/logrotate
/nix/store/9zng67f61haxg6nv6zbcv8snirmcjiw2-logrotate.conf
/nix/store/rs9vi7db2lf6p095mlrq2y18n6cx4qm1-mount-pstore.sh
/nix/store/1c6didq9p937l4l245g9gwhhbd7zkii5-unit-script-network-local-commands-start/bin/network-local-commands-start
/nix/store/k7mcxdaqvxp2bpqjkr8x2zfxf4y4x8i0-unit-script-network-setup-start/bin/network-setup-start
/nix/store/cxs4ldf6qi0mk7m6c65ynr8lzc39kpgs-unit-script-nix-gc-start/bin/nix-gc-start
/nix/store/i661qbzihv6965d06r4i47y64mrn56s0-nix-2.28.3/bin/nix-store
/nix/store/vkralpv82lkdkx5sfnwds5kn9izhdq19-unit-script-post-resume-start/bin/post-resume-start
/nix/store/amly6m5sy97168m3hg576xshfi6r94xf-unit-script-pre-sleep-start/bin/pre-sleep-start
/nix/store/mb92dnk1r0gghmxgxp93i2cfia8a3zdp-unit-script-prepare-kexec-start/bin/prepare-kexec-start
/nix/store/cg09nslw3w6afyynjw484b86d47ic1cb-coreutils-9.7/bin/true
/nix/store/qcick5756lqwm8qi21bc56ixdnbnswjb-unit-script-resolvconf-start/bin/resolvconf-start
/nix/store/583p5x4ywdkkfz4s94ddyixz7v77msya-util-linux-2.41-bin/sbin/hwclock
/nix/store/583p5x4ywdkkfz4s94ddyixz7v77msya-util-linux-2.41-bin/bin/agetty
/nix/store/0i9d6qp8zyfac5bj18lgagw1mnnrpk7c-shadow-4.17.4/bin/login
/nix/store/0yrknpk1j2a3lmwhgd2lrzplcmpmdbhs-unit-script-suid-sgid-wrappers-start/bin/suid-sgid-wrappers-start
```
We then print the entire runtime closure of these paths (`nix-store -qR`). We chose to skip some of the packages as the code from them never runs as root (e.g. lowdown) or are optional dependencies that are not used in most setups (e.g. aws-sdk-cpp).
