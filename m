From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tome2 (just needs an updated hash!)
Date: Thu, 04 Sep 2025 19:00:38 +0000
Message-ID: <440230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440230
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Trying to install any version of tome2 from any channel (stable, unstable, master) fails with error (below)

cc @cizra . I think that only the hash needs to be updated, or the hash of the ncurses dependency.

```
trying https://github.com/tome2/tome2/archive/3892fbcb1c2446afcb0c34f59e2a24f78ae672c4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/dq8kr0g1dhg017y6ys0hxnjkqmlaqyaw-ncurses-6.5-dev' from unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/rwsij5bsd64ji6akxw15rghiajqx5hxd-source.drv':
         specified: sha256-E6T5ZnsAzZ4cy2S8WvB0k3W4XGFsiA3TKTCSBqje+tw=
            got:    sha256-OL59zktCJGBHPE8Y89S+OdcnJ/Hj+dGif1DNhePEQXo=
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/search?query=tome2 results in a 500 Internal Server Error, so no idea. Please fix.

### Relevant log output

```console
bash> sudo nixos-rebuild switch --upgrade
unpacking 5 channels...
building Nix...
building the system configuration...
these 22 derivations will be built:
  /nix/store/q4pkv4bkfnk11psdma9s5kzq2kr81pdv-firefox-144.0a1.en-US.linux-x86_64.tar.xz.drv
  /nix/store/fw1whpmnbcqv5a327a2lj04jyynp3gf0-firefox-bin-unwrapped-144.0a1.drv
  /nix/store/05gx157387rixfckpikb3v1f8jpshz4l-firefox-bin-144.0a1.drv
  /nix/store/1z3fd75iz0sk6nh36wlcz0fljid7kfdh-tome2.desktop.drv
  /nix/store/rhks2ba4j8798vaha1g7n6i5fbxi6qq6-system-path.drv
  /nix/store/59226m8jx7md442r88g8436cllq9y7kr-etc-pam-environment.drv
  /nix/store/5ykq1262as351ibqh2kph4yi5gdx6bkl-dbus-1.drv
  /nix/store/rwsij5bsd64ji6akxw15rghiajqx5hxd-source.drv
  /nix/store/y53747q79ajm1aaz1hvkyrs2vsllwga7-tome2-2.4-unstable-2025-02-17.drv
  /nix/store/64frf66n4azf11rahcxpyqivxrkhnggx-user-environment.drv
  /nix/store/6gxa7wch98gwd60pii0vv3l102dxb334-X-Restart-Triggers-polkit.drv
  /nix/store/d5jjbm4frm8m2jjxn3y5861nbp3wmxhg-set-environment.drv
  /nix/store/7m1hvxd80jhhjvamza76bwa5csycpl73-etc-profile.drv
  /nix/store/xwxdhj0imi2fq11mfp7x64kf2n5ng0ja-X-Restart-Triggers-dbus.drv
  /nix/store/bbzz74w2m8d4n98pnng1yq19rb42a6b8-unit-dbus.service.drv
  /nix/store/fwjrlhpx5s3x4x2rcpzqz00aqf1d43p5-user-units.drv
  /nix/store/qd9095gk8c1gzpvvkcp2c4m20wqf27y6-unit-dbus.service.drv
  /nix/store/r19b2j4mlvr2n93n1d5phvda6a9ir9f6-unit-accounts-daemon.service.drv
  /nix/store/w4npdyxv8hjrnyvwcf3j1s6b6dsp0wir-unit-polkit.service.drv
  /nix/store/nnb3lw49m18m4fgimy7vvw8733ybn93r-system-units.drv
  /nix/store/izbc7d8zcqf5vddhlsrkn8alv0bsiqby-etc.drv
  /nix/store/mgk6i44n0jvf920sg1h8xg8k6cgwviky-nixos-system-framework-nixos-25.05.809350.0e6684e6c575.drv
these 3 paths will be fetched (10.34 MiB download, 147.68 MiB unpacked):
  /nix/store/yxnri7iwc4h8mp416jbp4mz1f7f43lzk-boost-1.87.0-dev
  /nix/store/dq8kr0g1dhg017y6ys0hxnjkqmlaqyaw-ncurses-6.5-dev
  /nix/store/7z6dbdwmnli73bjy9vccgdhwk44z3yl3-ncurses-6.5-man
copying path '/nix/store/7z6dbdwmnli73bjy9vccgdhwk44z3yl3-ncurses-6.5-man' from 'https://cache.nixos.org'...
copying path '/nix/store/yxnri7iwc4h8mp416jbp4mz1f7f43lzk-boost-1.87.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/1z3fd75iz0sk6nh36wlcz0fljid7kfdh-tome2.desktop.drv'...
building '/nix/store/rwsij5bsd64ji6akxw15rghiajqx5hxd-source.drv'...
building '/nix/store/q4pkv4bkfnk11psdma9s5kzq2kr81pdv-firefox-144.0a1.en-US.linux-x86_64.tar.xz.drv'...

trying https://github.com/tome2/tome2/archive/3892fbcb1c2446afcb0c34f59e2a24f78ae672c4.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/dq8kr0g1dhg017y6ys0hxnjkqmlaqyaw-ncurses-6.5-dev' from 'https://cache.nixos.org'...

trying https://archive.mozilla.org/pub/firefox/nightly/2025/09/2025-09-04-14-58-33-mozilla-central/firefox-144.0a1.en-US.linux-x86_64.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 2494k    0 2494k    0     0  2996k      0 --:--:-- --:--:-- --:--:-- 6498k
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/rwsij5bsd64ji6akxw15rghiajqx5hxd-source.drv':
         specified: sha256-E6T5ZnsAzZ4cy2S8WvB0k3W4XGFsiA3TKTCSBqje+tw=
            got:    sha256-OL59zktCJGBHPE8Y89S+OdcnJ/Hj+dGif1DNhePEQXo=
error: 1 dependencies of derivation '/nix/store/y53747q79ajm1aaz1hvkyrs2vsllwga7-tome2-2.4-unstable-2025-02-17.drv' failed to build
error: 1 dependencies of derivation '/nix/store/64frf66n4azf11rahcxpyqivxrkhnggx-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/izbc7d8zcqf5vddhlsrkn8alv0bsiqby-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mgk6i44n0jvf920sg1h8xg8k6cgwviky-nixos-system-framework-nixos-25.05.809350.0e6684e6c575.drv' failed to build
```

### Additional context

_No response_

### System metadata

bash> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.05 (Warbler), 25.05.809350.0e6684e6c575`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, nixos-hardware, nixos-master, nixos-stable-25.05, nixos-unstable"`
 - nixpkgs: `/nix/store/sccn471n09ql4h7933hvd0hvynylkdmr-nixos-25.05/nixos`

### Notify maintainers

@cizra 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440230
