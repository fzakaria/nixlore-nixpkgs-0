From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hyprland: wrapper source is a bash script and fails the ensure-wrapper-integrity ELF check
Date: Mon, 12 Oct 2026 02:39:57 +0000
Message-ID: <573049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573049
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

With `programs.hyprland.enable = true`, any NixOS configuration fails to build
`system.build.toplevel` at the `ensure-wrapper-integrity` check.

The `programs.hyprland` module sets a capability wrapper:
```nix
    security.wrappers.Hyprland = {
      owner = "root";
      group = "root";
      capabilities = "cap_sys_nice+ep";
      source = lib.getExe cfg.package;
    };
```
`lib.getExe cfg.package` resolves to `.../bin/Hyprland`, but that file is a
`wrapProgram` shell script, not an ELF binary: `pkgs.hyprland` moves the real
binary to `bin/.Hyprland-wrapped` and installs a bash wrapper in its place.

Since #570085 re-applied the `ensure-wrapper-integrity` check (originally
#567913), which requires every `security.wrappers.<name>.source` to be an ELF
executable, the module no longer builds. The check is doing what it is designed
to do; the module is passing it a script.

This is the same class of bug as the sunshine report in #559144 (a capability
wrapper whose target silently becomes a shell script because of an unrelated
`wrapProgram`).

### Steps to reproduce

1. In a NixOS configuration, enable the module:
       programs.hyprland.enable = true;
   (leave `programs.hyprland.package` at its default)

2. Build the system:
       nix build .#nixosConfigurations.<host>.config.system.build.toplevel
   or
       nixos-rebuild build

3. The build fails at `ensure-wrapper-integrity`.

### Expected behaviour

The configuration builds successfully, and the capability wrapper's target is
an ELF executable (`bin/.Hyprland-wrapped`), so the ELF integrity check passes.

### Screenshots

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/llns846cjhblr8hnpdbbwzhm59wh2iaw-ensure-wrapper-integrity.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/aik19dsr13bv58bir37wnl41mgws7hh9-ensure-wrapper-integrity
       Last 4 log lines:
       > Checking that Nix store paths of all wrapped programs exist and are ELF executables... FAIL
       > The target executable /nix/store/yifyvbi17hpss3qdwirqp6l32p5gi78b-hyprland-0.56.2/bin/Hyprland is not an ELF! This is a security risk.
       > Script wrappers (e.g. bash or python) are commonly susceptible to dangerous env var injections.
       >
```
### Additional context

The offending line is in `nixos/modules/programs/wayland/hyprland.nix`:
```nix
    # Hyprland needs permissions to give itself SCHED_RR on startup:
    # https://github.com/hyprwm/Hyprland/blob/main/src/init/initHelpers.cpp
    security.wrappers.Hyprland = {
      owner = "root";
      group = "root";
      capabilities = "cap_sys_nice+ep";
      source = lib.getExe cfg.package;
    };
```
This wrapper was introduced by #507419. `pkgs.hyprland`'s `postInstall` runs:

    wrapProgram $out/bin/Hyprland --suffix PATH : ...

so `bin/Hyprland` is a bash script and `bin/.Hyprland-wrapped` is the ELF.

Possible fixes (pick one):

1. Module-side: point the wrapper at the ELF, e.g.
       source = "${cfg.package}/bin/.Hyprland-wrapped";
   (relies on a makeWrapper implementation detail)
2. Package-side: build `bin/Hyprland` with `makeBinaryWrapper` instead of
   `makeWrapper`, so the wrapper itself is an ELF (same technique as #572765).

There is currently no way to opt out: `security.enableWrappers` cannot be
disabled safely, and `programs.hyprland` has no option to disable the wrapper
(a PR to add one, #540487, was closed unmerged).

Related: #559144 (sunshine, same root cause), #569444 (ccache, same motivation),
#567913 / #570085 (the check itself).

Workaround in user config:
```nix
    security.wrappers.Hyprland.source =
      lib.mkForce "${config.programs.hyprland.package}/bin/.Hyprland-wrapped";
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.40.1-microsoft-standard-WSL2, NixOS, 26.11 (Zokor), 26.11.20261012.cf85aa9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/m8z54qbajk6k0j507adnqb789andpspi-source`

### Notify maintainers

@NixOS/hyprland @ErrorNoInternet @GrimmTheShrimp

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573049
