From: "jlp237" <jlp237@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/prefect: ExecStart hardcodes `pkgs.prefect` instead of `cfg.package`, so `services.prefect.package` has no effect on running units
Date: Mon, 18 May 2026 14:39:42 +0000
Message-ID: <521606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521606
X-GitHub-Login: jlp237
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Unstable (26.05) — reproduced on master as of today; the offending lines are still present.

### Describe the bug

`nixos/modules/services/scheduling/prefect.nix` hardcodes `${pkgs.prefect}/bin/prefect` in the `ExecStart` of both the `prefect-server` and `prefect-worker` systemd units (see [`prefect.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/scheduling/prefect.nix)), instead of using `${cfg.package}/bin/prefect`. The module exposes a `services.prefect.package` option, but setting it has **no effect on the running services** — only the `environment.systemPackages = cfg.package;` line further down honours it.

This is surprising because every other `services.*` NixOS module that exposes a `package` option uses it in `ExecStart`. Users who want to ship a patched / version-overridden Prefect via `services.prefect.package = myPrefect;` silently get the stock `pkgs.prefect` instead.

### Steps to reproduce

1. Apply the following NixOS config:

    ```nix
    { pkgs, ... }:
    let
      myPrefect = pkgs.prefect.overrideAttrs (_: { pname = "prefect-marker"; });
    in {
      services.prefect.enable = true;
      services.prefect.package = myPrefect;
    }
    ```
2. Build the system and inspect the unit:

    ```bash
    nixos-rebuild build
    grep ExecStart result/etc/systemd/system/prefect-server.service
    ```
3. Observe that the ExecStart still references the stock `pkgs.prefect`, not the override.

### Expected behaviour
```
ExecStart=/nix/store/...-prefect-marker-X.Y.Z/bin/prefect server start ...
```
### Actual behaviour
```
ExecStart=/nix/store/...-prefect-X.Y.Z/bin/prefect server start ...
```
`services.prefect.package` is silently ignored. The only working workaround today is to override `pkgs.prefect` itself via `nixpkgs.overlays`, which is heavier than necessary and surprises module users.

### Additional context

Two-line proposed fix: in `nixos/modules/services/scheduling/prefect.nix`, replace both occurrences of `${pkgs.prefect}/bin/prefect` in the `ExecStart` lines of the `prefect-server` and `prefect-worker` services with `${cfg.package}/bin/prefect`. No behaviour change for users who don't set `services.prefect.package`. Happy to send a PR if a maintainer can confirm the direction.

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.94.0`
 - channels(root): `<none — flake-based>`
 - nixpkgs: `github:NixOS/nixpkgs/nixpkgs-unstable`
```
### Notify maintainers

The module has no `meta.maintainers` block of its own; pinging the `pkgs.prefect` package maintainers per `meta.maintainers`:

@happysalada @mrmebelman

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

I assert that this issue is relevant for Nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521606
