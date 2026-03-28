From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webkitgtk: build fails with enableExperimental = true; missing librice dependency
Date: Sat, 28 Mar 2026 18:36:35 +0000
Message-ID: <504443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504443
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`webkitgtk` 2.52.0 fails to build when `enableExperimental = true` due to a missing `librice` dependency. This breaks any package that uses this override, in my case `dorion`.

### Steps to reproduce

`nix build nixpkgs#dorion`

Or any evaluation that uses:
`webkitgtk_4_1.override { enableExperimental = true;}`

### Expected behaviour

`webkitgtk` should build successfully by adding `librice` to `buildInputs` when `enableExperimental = true`.

### Screenshots

_No response_

### Relevant log output

```console
-- Checking for module 'rice-proto'
  --   No package 'rice-proto' found
  -- Checking for module 'rice-io'
  --   No package 'rice-io' found
  -- Could NOT find Rice (missing: Io Proto) (Required is at least version "0.1.1")
  CMake Error at Source/cmake/GStreamerChecks.cmake:72 (message):
    librice-{io,proto} is needed for USE_LIBRICE.
```

### Additional context

- Hydra confirms `dorion` is failing with "Dependency failed"
- Default `webkitgtk_4_1` (with `enableExperimental = false`) builds fine
- It seems like the regression was introduced by the `webkitgtk` 2.50.6 -> 2.52.0 bump on March 21st

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/connor/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/connor/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/connor/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/connor/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/mh58z81w3jic0pla0j4yh5sq7ydc2kvy-lix-2.94.0/share`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@bobby285271 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504443
