From: "xeniarose" <xeniarose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: racket: Wrapping launcher scripts causes incorrect argv[0]
Date: Sat, 27 Sep 2025 04:08:32 +0000
Message-ID: <446536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446536
X-GitHub-Login: xeniarose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Currently, racket uses `wrapGAppsHook3`, which causes everything in `bin` to be wrapped. Since `bin` is a combination of actual executables as well as `raco setup` generated launcher scripts, this results in effectively double-wrapping things like `drracket` and `raco` itself, which is a problem because the launcher scripts pass *their* `$0` to `racket -N` to determine the effective name of the executable.

I believe this should be fixable by making the racket packages only wrap ELF files, and skip wrapping any launcher scripts

- `bin/racket`
- `lib/racket/gracket` (not typically wrapped but would need to be wrapped if scripts are not wrapped)
- `bin/mred`
- `bin/mzscheme`
- don't wrap anything else

### Steps to reproduce

For example: `raco pkg --help` shows `.raco-wrapped` in its own help output instead of `raco`
```
Usage: .raco-wrapped pkg <subcommand> [option ...] <arg ...>
  where any unambiguous prefix can be used for a subcommand

This tool is used for managing installed packages.

For help on a particular subcommand, use '.raco-wrapped pkg <subcommand> --help'
  .raco-wrapped pkg install            Install packages
  .raco-wrapped pkg update             Update packages
  .raco-wrapped pkg uninstall          Uninstall packages
  .raco-wrapped pkg remove             Redirects to .raco-wrapped pkg uninstall
  .raco-wrapped pkg new                Populate a new directory with the stubs of a package
  .raco-wrapped pkg show               Show information about installed packages
  .raco-wrapped pkg migrate            Install packages installed for other version/name
  .raco-wrapped pkg create             Bundle package from a directory or installed package
  .raco-wrapped pkg config             View and modify the package manager's configuration
  .raco-wrapped pkg catalog-show       Show package information as reported by catalogs
  .raco-wrapped pkg catalog-copy       Copy/merge package name catalogs
  .raco-wrapped pkg catalog-archive    Copy catalog plus packages
  .raco-wrapped pkg archive            Create catalog from installed packages
  .raco-wrapped pkg empty-trash        Delete old package installations from the trash directory
```
This happens because the raco launcher, renamed to `.raco-wrapped`, passes `$0` to `racket -N`
```
#!/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/sh
# This script was created by make-mzscheme-launcher

# {{{ bindir
bindir="/nix/store/hxxpvkgj20w876a38r0q3x58k1vs4yvz-racket-8.16/bin"
# }}} bindir

exec "${bindir}/racket" -N "$0" '-l-' 'raco/main.rkt'  ${1+"$@"}
```
### Expected behaviour

Launcher scripts should not pass the wrapped executable name to `racket -N`, but should use the original executable name

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.05 (Warbler), 25.05.20250915.7ff8370`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/4zgk39pmjarw5h2sqdciz1nq0js2v4rq-plasma-workspace-6.3.6/etc/xdg/nix/nix.conf:/nix/store/3az76rm41sykvkyli2kgjfdvc6w2y1d7-kglobalacceld-6.3.6/etc/xdg/nix/nix.conf:/nix/store/ha5bz1idyqdrbk2hi7sn8qvc06bwclv6-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/dc415xs9m5fpj1ajp5z0wvrw6xm7xy1k-lix-2.93.3/share`
 - nixpkgs: `/nix/store/hr421d4mzdklr8cy167r7hpn297prc3n-source`

### Notify maintainers

@rc-zb

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446536
