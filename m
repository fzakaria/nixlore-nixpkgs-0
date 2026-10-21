From: "yushisora" <yushisora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: passage: unable to add plugin passthru
Date: Wed, 21 Oct 2026 06:58:48 +0000
Message-ID: <576711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576711
X-GitHub-Login: yushisora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I have been using passage with plugin passthru since #524417 was merged. But after #570275, the passthru fails with:
`Builder called die: Cannot wrap '/nix/store/p1avj59rp7lg7fkxwhcbag5p9a5jgyrg-passage-env/bin/passmenu' because it does not exist`

Here is my config for passage with plugin passthru
```nix
environment.systemPackages = [
  (pkgs.passage.withExtensions (exts: [exts.pass-otp]))
]
```

### Steps to reproduce

1. Add passage with plugin passthru to `environment.systemPackages`
2. rebuild

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:Nixos/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.passage.withExtensions (exts: [exts.pass-otp]);
    };
}
```

### Expected behaviour

build without fail

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/ndixj7z5npdwgbi6k70vkggid96zd0kv-passage-env.drv' failed with exit code 1;
       last 12 log lines:
       > structuredAttrs is enabled
       > created 7 symlinks in user environment
       >
       > Builder called die: Cannot wrap '/nix/store/p1avj59rp7lg7fkxwhcbag5p9a5jgyrg-passage-env/bin/passmenu' because it does not exist
       > Backtrace:
       > 7 assertExecutable /nix/store/r1dlgsvijivj3j3s8maibhl9fsblbwff-make-shell-wrapper-hook/nix-support/setup-hook
       > 229 wrapProgramShell /nix/store/r1dlgsvijivj3j3s8maibhl9fsblbwff-make-shell-wrapper-hook/nix-support/setup-hook
       > 224 wrapProgram /nix/store/r1dlgsvijivj3j3s8maibhl9fsblbwff-make-shell-wrapper-hook/nix-support/setup-hook
       > 1830 genericBuild /nix/store/4rgz2pgx20yk0pxnm03yvl6dq2cay5hi-stdenv-linux-no-cc/setup
       > 1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
       > 3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
       >
       For full logs, run:
           nix log /nix/store/ndixj7z5npdwgbi6k70vkggid96zd0kv-passage-env.drv
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.1.13, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: aarch64-linux
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yushi/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yushi/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf
:/home/yushi/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yushi/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:
/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/5ws4nalrn527jdysxd5s07xd94dhx1kf-lix-2.95.4/share`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`

### Notify maintainers

Since this involves both `pass` and `passage`, I guess I will have to ping maintainers from both of the packages.

pass:
@fpletz
@tadfisher
@globin
@ryan4yin

passage:
@KAction
@Ma27

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576711
