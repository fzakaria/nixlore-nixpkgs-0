From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ncps
Date: Thu, 15 Oct 2026 19:16:56 +0000
Message-ID: <574569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574569
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Run `nix build nixpkgs/3bc3745537d688313c5e82bba9f1adb36799c635#ncps` on an aarch64-linux machine.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349120500

### Relevant log output

```console
--- FAIL: TestDoRequest_NoBackoffOnFinalAttempt (0.76s)
    backoff_guard_test.go:57: 
        	Error Trace:	/build/source/pkg/cache/upstream/backoff_guard_test.go:57
        	Error:      	"752.424107ms" is not less than "300ms"
        	Test:       	TestDoRequest_NoBackoffOnFinalAttempt
        	Messages:   	backoff must not be applied after the final attempt (elapsed 752.424107ms)
FAIL
FAIL	github.com/kalbasit/ncps/pkg/cache/upstream	4.068s
FAIL
```

### Additional context

First broken after https://github.com/NixOS/nixpkgs/pull/529765.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.11 (Zokor), 26.11.20261008.e7439b6-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.3
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wjd4rwhbl98g8pwqb0ms9pmv364zly6b-lix-2.95.3/share`
 - nixpkgs: `/nix/store/bkymdjz38xyp4gk1d2hy6lg2vkjdv5cd-nixpkgs-20261008.e7439b6-patched`


### Notify maintainers

@kalbasit 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/574569
