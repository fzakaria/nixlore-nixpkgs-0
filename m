From: "cris441git" <cris441git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rpcs3
Date: Thu, 01 Oct 2026 19:36:22 +0000
Message-ID: <569145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569145
X-GitHub-Login: cris441git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Add rpcs3 to your packages (unstable version)
2. Rebuild

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.rpcs3.x86_64-linux

### Relevant log output

```console
building the system configuration...
error: Cannot build '/nix/store/4gqhhyk73knqcff9fgcz87zjwmqbz8rl-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source
       Last 25 log lines:
       >  * branch            fc93d932c8560f763f5223c0a4165cc53bceeb3f -> FETCH_HEAD
       > Switched to a new branch 'fetchgit'
       > Submodule '3rdparty/SoundTouch/soundtouch' (https://github.com/RPCS3/soundtouch.git) registered for path 'SoundTouch/soundtouch'
       > Submodule 'asmjit' (https://github.com/asmjit/asmjit.git) registered for path 'asmjit/asmjit'
       > Submodule '3rdparty/feralinteractive/feralinteractive' (https://github.com/FeralInteractive/gamemode.git) registered for path 'feralinteractive/feralinteractive'
       > Submodule '3rdparty/fusion/fusion' (https://github.com/xioTechnologies/Fusion.git) registered for path 'fusion/fusion'
       > Submodule '3rdparty/stblib/stb' (https://github.com/nothings/stb.git) registered for path 'stblib/stb'
       > Submodule '3rdparty/wolfssl' (https://github.com/wolfSSL/wolfssl.git) registered for path 'wolfssl/wolfssl'
       > Submodule '3rdparty/yaml-cpp' (https://github.com/RPCS3/yaml-cpp.git) registered for path 'yaml-cpp/yaml-cpp'
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/SoundTouch/soundtouch'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/asmjit/asmjit'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/feralinteractive/feralinteractive'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/fusion/fusion'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/stblib/stb'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/wolfssl/wolfssl'...
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/yaml-cpp/yaml-cpp'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: expected flush after ref listing
       > fatal: clone of 'https://github.com/RPCS3/yaml-cpp.git' into submodule path '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/yaml-cpp/yaml-cpp' failed
       > Failed to clone '3rdparty/yaml-cpp/yaml-cpp'. Retry scheduled
       > Cloning into '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/yaml-cpp/yaml-cpp'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: expected flush after ref listing
       > fatal: clone of 'https://github.com/RPCS3/yaml-cpp.git' into submodule path '/nix/store/f9sddd84rrzcag3ahp00jy21q7lb8wlb-source/3rdparty/yaml-cpp/yaml-cpp' failed
       > Failed to clone '3rdparty/yaml-cpp/yaml-cpp' a second time, aborting
       For full logs, run:
         nix log /nix/store/4gqhhyk73knqcff9fgcz87zjwmqbz8rl-source.drv
error: Cannot build '/nix/store/z3icy6wywfrxl7pnm8jna7bwpd8qk2ay-rpcs3-0.0.42-unstable-2026-08-15.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/98w4a80qd08jw93hfw3wr62fnkawvfrc-rpcs3-0.0.42-unstable-2026-08-15
error: Cannot build '/nix/store/83azp00hdysw8sq0348ch91aiiwpxy6w-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/840x4gkm7dn8p38zyz8knwhsk1zw6iwl-user-environment
error: Cannot build '/nix/store/0038197p2vsnhfw2yqkb6k9wp211vpwz-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sf8g49z938jrajh3waq4zyzz7kjgmjrv-etc
error: Cannot build '/nix/store/k1sy951y9fbr42lk9wbkz5awwl7y6g5i-nixos-system-nixos-26.11.20261001.c59305b.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b9b3xchwiia4222hnljz40bjg7y9pd3z-nixos-system-nixos-26.11.20261001.c59305b
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

Is this a skill issue or a actual bug, let me know. Also this is my first issue! ;)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569145
