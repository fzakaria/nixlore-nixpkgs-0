From: "MayurSaxena" <MayurSaxena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/init-script: generated script relies on /bin/sh
Date: Thu, 31 Jul 2025 03:04:49 +0000
Message-ID: <429739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429739
X-GitHub-Login: MayurSaxena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When utilising `boot.loader.initScript.enable  = true`, the generated script in `/sbin/init` relies on `#! /bin/sh`.

However, with impermanent setups (i.e. an LXC container where `/bin` does not persist on reboot), the script will be unable to run as no symlink is created at this point in the boot process.

I believe the fix would be to replace the reference to `#! /bin/sh` in the contents (in file `init-script-builder.sh`) with a reference to the path of `pkgs.bash` (i.e. something in the Nix store). I think that can be done by adding in a `@bash@` variable before `/bin/sh` to be substituted. Presumably that's the same one that is also being used by the `default-config` init file for the new generation being passed to `init-script-builder.sh`, but I'm also way too new to NixOS to say that with confidence.

### Steps to reproduce

1. LXC container with a root filesystem that wipes itself on reboot. (/boot, /nix and other desired folders persist, but things like /bin are gone) and `boot.loader.initScript.enable  = true`.
2. Use `nixos-rebuild switch` to apply a new generation, which in turn will overwrite `/sbin/init` with a shell script running under `#! /bin/sh` and simply exec's the newly generated `init` file in the Nix store. 
3. Reboot the container, which is when `/bin` no longer exists (and therefore neither does `/bin/sh`). The container will be unable to execute the `init` script and fail to start.

### Expected behaviour

The container should start and apply the new generation.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-11-pve, NixOS, 25.11 (Xantusia), 25.11.20250730.e44b8dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/q2hbkyvd9ikks0wprx53piwvk7mngg41-source`

### Notify maintainers

@yuyuyureka 

---

I couldn't find a list of proper maintainers so not even sure how familiar you both will be with this. However, even if you could just lend your experience and fact check my logic that would be much appreciated!

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429739
