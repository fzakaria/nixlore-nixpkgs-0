From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: --diff is incompatible with --target-host
Date: Fri, 10 Apr 2026 21:53:41 +0000
Message-ID: <508766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508766
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When using `--diff` along with `--target-host user@host`, `nixos-rebuild` tries to diff the newly built config against the `/run/current-system` of the machine that `nixos-rebuild` is *running on*, not *deploying to*. This leads to either:
- failures to deploy, as the target system doesn't have the store path to diff against and `nix store diff-closures` errors out; or
- incorrect diff results, since comparing the closure of the build system and target system doesn't make sense (i assume, but have not tested)

### Steps to reproduce

1. Have a NixOS configuration to be deployed to a target host.
2. Deploy the configuration, passing both `--diff` and `--target-host user@root`. My precise deploy command for testing this was
```sh
nixos-rebuild switch --diff --target-host root@atlas --flake .#atlas
```
but usually I use (with a custom deploy script supplying the store path)
```
nixos-rebuild switch --no-reexec --diff --target-host root@atlas --store-path /nix/store/k3g9f9wpzxdb98l72lf8vf0pkzbas7gm-nixos-system-atlas-26.05pre-git
```
### Expected behaviour

`nixos-rebuild switch --diff` should compare against `/run/current-system` on the *target* system, not the system that `nixos-rebuild` is running on.

### Screenshots

_No response_

### Relevant log output

Note: In these logs, `moonrise` is the laptop from which I'm deploying, and `atlas` is the server I'm deploying to.
```console
building the system configuration...
copying 0 paths...
<<< /nix/store/9m8a86sqcaikw1d99bq09wc9ndw5f9l0-nixos-system-moonrise-26.05pre-git
>>> /nix/store/k3g9f9wpzxdb98l72lf8vf0pkzbas7gm-nixos-system-atlas-26.05pre-git
don't know how to build these paths:
  /nix/store/9m8a86sqcaikw1d99bq09wc9ndw5f9l0-nixos-system-moonrise-26.05pre-git
error: path '/nix/store/9m8a86sqcaikw1d99bq09wc9ndw5f9l0-nixos-system-moonrise-26.05pre-git' is required, but there is no substituter that can build it
Command 'ssh -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.cxee_e69/ssh-%n -o ControlPersist=60 root@atlas -- /bin/sh -c ''"'"'exec env -i PATH="${PATH-}" "$@"'"'"'' sh nix --extra-experimental-features ''"'"'nix-command flakes'"'"'' store diff-closures /nix/store/9m8a86sqcaikw1d99bq09wc9ndw5f9l0-nixos-system-moonrise-26.05pre-git /nix/store/k3g9f9wpzxdb98l72lf8vf0pkzbas7gm-nixos-system-atlas-26.05pre-git' returned non-zero exit status 1.
```
### Additional context

I believe this failure is happening because of this call to `.readlink()`:

https://github.com/NixOS/nixpkgs/blob/8301788fe3f5d51d01153779df8ae1b8272d710c/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py#L322-L329

That reads the link on the system that is running `nixos-rebuild`, not the target with the actual system config. This was added in this comment chain: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2794508471. I do think that showing the real store path is nice, but not when it breaks deployment :) The reason I didn't just make a PR to remove the `.readlink()` call is because I'm not familiar enough with the problem space to know if there's a way to have both the real path and compatibility with `--target-host`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.10, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0-dev-bc9fb560ac2d
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/whispers/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/whispers/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/whispers/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/whispers/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/whispers/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yq778nni1b9ipm4aqhr4a8c4y5cim9rv-lix-2.96.0-dev-bc9fb560ac2d/share`
 - nixpkgs: `/nix/store/8h0aqffan2np6f28n8mz6rbkq4ndnhbn-source`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/508766
