From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pleroma
Date: Sun, 28 Dec 2025 16:55:39 +0000
Message-ID: <474843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474843
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`git checkout master && nix-build -A pleroma`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> make[1]: Leaving directory '/build/vix-0.26.0/c_src'
       > Compiling 27 files (.ex)
       >
       > == Compilation error in file lib/vix/vips/operation.ex ==
       > ** (Enum.EmptyError) empty error
       >     (elixir 1.17.3) lib/enum.ex:2474: Enum.reduce/2
       >     lib/vix/vips/operation.ex:23: anonymous fn/1 in :elixir_compiler_31.__MODULE__/1
       >     (elixir 1.17.3) lib/enum.ex:1703: Enum."-map/2-lists^map/1-1-"/2
       >     (elixir 1.17.3) lib/enum.ex:1703: Enum."-map/2-lists^map/1-1-"/2
       >     lib/vix/vips/operation.ex:21: (module)
       For full logs, run 'nix log /nix/store/zfjglnyr9h8zx33in4vn434xgbl7vqxx-vix-0.26.0.drv'.
error: 2 dependencies of derivation '/nix/store/vzvpcwmkfvl2skp0gi7rc4ygglhxf9jk-pleroma-2.9.1.drv' failed to build
```

### Additional context

broken by vips 8.18.0, [here](https://github.com/NixOS/nixpkgs/pull/472179)

[upstream tracking issue](https://github.com/akash-akya/vix/issues/206)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/colin/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/etc/profiles/per-user/colin/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - nixpkgs: `/nix/store/4fhrbpzkwvx0a9vmqhaz85prkdlkqj1k-8jvcnnb38w5civmzimj3vz6n20kllp7m-nixpkgs-master-sane`


### Notify maintainers

@picnoir do you know how responsive upstream `vips` is? wondering if it makes sense to create a pleroma-specific pin of vips 8.17.3 until tip is fixed. i also see that pleroma has tagged 3.0.0, but not sure if taking an update would fix this issue.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/474843
