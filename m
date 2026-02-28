From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ncps
Date: Sat, 28 Feb 2026 22:08:28 +0000
Message-ID: <495327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495327
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
  services.ncps = {
    enable = true;
    cache = {
      hostName = "cache.curious.host";
      maxSize = "50G";
      lru.schedule = "0 2 * * *";
      allowPutVerb = true;
      allowDeleteVerb = true;
      upstream = {
        urls = [
          "https://cache.nixos.org"
          "https://mirrors.sjtug.sjtu.edu.cn/nix-channels/store"
          "https://nix-community.cachix.org"
          "https://cache.garnix.io"
        ];
        publicKeys = [
          "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "cache.garnix.io:CTFPyKSLcx5RMJKfLo5EEPUObbA78b0YQ2DTCJXqr9g="
        ];
      };
    };
  };
```

Add this option to NixOS config, and config nixpkgs to unstable, then rebuild.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building the system configuration...
[1/4/16 built, 0.0 MiB DL] building ncps-0.9.1 (checkPhase):    Clean up after Dev Table Operations... ✅ [1/4/16 built, 0.0 MiB DL] building ncps-0.9.1 (checkPhase): Test Connection Test (to test-db)... ✅ Succe[1/4/16 built, 0.0 MiB DL] building ncps-0.9.1 (checkPhase): Test User Create Logic (test-123)... ✅ Succe[1/4/16 built, 0.0 MiB DL] building ncps-0.9.1 (checkPhase):    Clean up after Test Table Operations... ✅error: builder for '/nix/store/w8jyzldmr3csjccrr5z7x7669wdm85vb-ncps-0.9.1.drv' failed with exit code 1;
       last 25 log lines:
       >                     Error Trace:    /build/source/pkg/cache/cache_distributed_test.go:1106
       >                         Error:          Not equal:
       >                                     expected: 3
       >                                    actual  : 1
       >                    Test:           TestDistributedBackends/MySQL/CDCProgressiveStreamingDuringChunking
       >                    Messages:       all instances should succeed
       >             cache_distributed_test.go:1108:
       >                      Error Trace:    /build/source/pkg/cache/cache_distributed_test.go:1108
       >                         Error:          Not equal:
       >                                     expected: 0
       >                                    actual  : 2
       >                    Test:           TestDistributedBackends/MySQL/CDCProgressiveStreamingDuringChunking
       >                    Messages:       no instances should fail
       >             cache_distributed_test.go:1120: SUCCESS: All instances started streaming with TTFB close to download time (progressive streaming working)
       > FAIL
       > FAIL     github.com/kalbasit/ncps/pkg/cache      289.032s
       > FAIL
       > 🛑 Stopping MinIO...
       > ✅ MinIO stopped and cleaned up
       > 🛑 Stopping MariaDB...
       > ✅ MariaDB stopped and cleaned up
       > 🛑 Stopping PostgreSQL...
       > ✅ PostgreSQL stopped and cleaned up
       > 🛑 Stopping Redis...
       > ✅ Redis stopped and cleaned up
       For full logs, run:
            nix log /nix/store/w8jyzldmr3csjccrr5z7x7669wdm85vb-ncps-0.9.1.drv
error: 1 dependencies of derivation '/nix/store/prc1vgzqi17j5s194wx8sd3qlkjw0f37-ncps-wrapper.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yzbyybpxahgsgdpid3bvgdvjcw09d9cv-unit-script-ncps-pre-start.drv' failed to build
error: 2 dependencies of derivation '/nix/store/s0nj85zmpcns8lk159d63c0bkl256xg8-unit-ncps.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/chrfhl8v0j98l4xq7pc58lzgyii54ziw-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0xx9a416c08c777ia2fwz7pmapwrf9ni-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nrnyxpk987mamacdfc8szjx13i4i3avr-etc-json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/80jqkc9vzh8w1ih7v464n73zybh5yvk7-activate.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l2rpc6w7p5ha4y1dxkk9wvjg35hnakly-etc-dump.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7x8yi13h2w0dnaql4lr7c6ad26wzlr12-nixos-system-Server-Ideapad-G480-26.05.20260223.2fc6539.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths 
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/curious/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/curious/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/curious/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/curious/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qjr1fm8hzppvjmmhk4slxxpa9iv3djfd-lix-2.94.0/share`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495327
