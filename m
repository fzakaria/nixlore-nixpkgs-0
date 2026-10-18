From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: use home as the desktop backend working directory
Date: Sun, 18 Oct 2026 17:26:41 +0000
Message-ID: <575673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575673
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktop wrapper loads `$out/libexec/t3code/apps/desktop` with generic Electron, so `app.isPackaged` is false. Upstream then uses the application root as the backend working directory. In this installation that directory is in the read-only Nix store, and becomes the default for backend operations that fall back to the process cwd.

Set `backendCwd` to the user's home directory in `postPatch`, matching upstream's binary releases' behavior.

Reference: [llm-agents.nix](https://github.com/numtide/llm-agents.nix/blob/14f2728181ecf9f5da168b72799bc9f42ae51803/packages/t3code/unwrapped.nix).

Upstream selection and consumption: [DesktopEnvironment.ts](https://github.com/pingdotgg/t3code/blob/v0.1.0/apps/desktop/src/app/DesktopEnvironment.ts#L220) and [DesktopBackendConfiguration.ts](https://github.com/pingdotgg/t3code/blob/v0.1.0/apps/desktop/src/backend/DesktopBackendConfiguration.ts#L600).

Validation on x86_64-linux:

- Built `t3code.unwrapped` with sandboxing enabled using `nix build --impure --no-link --expr '(import ./. { system = "x86_64-linux"; }).t3code.unwrapped'`.
- Reproduced the issue with the unmodified master package: its real backend child starts in `$out/libexec/t3code`.
- Launched the patched installed desktop executable with a temporary HOME, isolated XDG directories, a private D-Bus session, and Xvfb. Read `/proc/<backend-pid>/cwd` for the actual `apps/server/dist/bin.mjs --bootstrap-fd` child, and confirmed it equals the temporary HOME. The child remained running after the check.
- `nixfmt --check pkgs/by-name/t3/t3code/unwrapped.nix` and `git diff --check` passed.

AI assistance: Codex (gpt-6.1-sol) prepared the change, commit message, PR description, and temporary Python runtime check.

cc @iamanaws @qweered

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575673
base-commit: bf2113a7132689b248b381179df77d6a52358996
