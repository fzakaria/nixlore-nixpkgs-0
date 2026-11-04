From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] handy: honor WEBKIT_DISABLE_DMABUF_RENDERER, add dotool and gsettings schemas on Linux
Date: Wed, 04 Nov 2026 12:54:36 +0000
Message-ID: <583182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583182
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

```diff
 Linux environment / runtime
- force WEBKIT_DISABLE_DMABUF_RENDERER=1 in app and wrapper
+ honor an explicit value; keep =1 when unset
+ dotool on wrapper PATH
+ desktop GSettings schemas in wrapper data search path
```

Backport the application hunk from [cjpais/Handy#2249](https://github.com/cjpais/Handy/pull/2249), pinned to [48a3d8e](https://github.com/cjpais/Handy/commit/48a3d8e9ee456c1c6a3b7223779271c457890b4d). Handy 0.9.8 still assigns the variable unconditionally. Match the accepted upstream wrapper semantics with `--set-default`: explicitly supplied values, including `0`, survive; the crash-protective `1` default remains.

Add `dotool` to the Linux wrapper PATH, since [the clipboard implementation](https://github.com/cjpais/Handy/blob/v0.9.8/src-tauri/src/clipboard.rs) discovers and invokes it for Wayland typing/paste. Add `gsettings-desktop-schemas` to Linux `buildInputs`, so `wrapGAppsHook4` exposes the desktop schemas used by GTK/WebKit. The upstream [Linux development environment](https://github.com/cjpais/Handy/blob/v0.9.8/flake.nix) also includes these schemas.

No Cargo optimization/profile changes or version bump are included. A future update to a release containing #2249 should drop the fetchpatch while retaining the wrapper/dependency corrections.

## Evidence

- **Before (source inspection):** application and wrapper override explicitly supplied renderer settings; dotool is searched for on PATH but not supplied by the wrapper.
- **After (source):** the application uses `var_os(...).is_none()` and the wrapper uses `--set-default`; the wrapper supplies dotool and the schemas through existing GApps-hook conventions.
- Graphical behavior and WebKit sizing have not been manually tested.

## Merge Danger

**Door:** two-way

**Blast Radius:** Linux

The default renderer workaround stays enabled; only explicit caller settings take precedence. New runtime dependencies enlarge the Linux closure.

Build evidence: `nix build --no-link --print-out-paths --impure --expr '(import ./. { system = "x86_64-linux"; }).handy'` succeeded on x86_64-linux, producing `/nix/store/kcarwlq76pg6mjkd8zah3f5larprxb18-handy-0.9.8`. The fetchpatch applied cleanly, 275 Rust unit tests passed, and the GApps wrapper was generated. No graphical launch, hardware-backed typing/transcription, nixpkgs-review, or NixOS VM test was run.

Prepared with an AI coding assistant; I reviewed and tested the change.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583182
base-commit: 13e53762c5afaf384d4614e94527a9ccfafe41d0
