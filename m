From: "zhmgczh" <zhmgczh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnatPackages.gnatprove: report unsupported GNAT via meta.problems
Date: Wed, 14 Oct 2026 15:50:43 +0000
Message-ID: <574045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574045
X-GitHub-Login: zhmgczh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the default GNAT was bumped to 16, `gnatprove` (= `gnatPackages.gnatprove`) and `gnat16Packages.gnatprove` evaluate to `null` because `pkgs/top-level/ada-packages.nix` returns `null` for GNAT ≥ 16. CI silently skips the attribute, and users who reference it get an error that names neither the package nor the reason:
```
error: A definition for option `environment.systemPackages."[definition 1-entry 1]"' is not of type `package'. Definition values:
- In `/etc/nixos/configuration.nix': null
```
This PR always calls the package and, when there is no spark2014 source for the GNAT version, marks it broken through a `meta.problems` entry (as `buildPythonPackage` does for unsupported interpreters). The same configuration now fails with:
```
error: Refusing to evaluate package 'gnatprove-fsf-16' in …/pkgs/development/ada-modules/gnatprove/default.nix:179 because it has problems:
- unsupported-gnat-version (kind "broken"): GNATprove depends on a specific GNAT version and has not been packaged for GNAT 16 yet.
Use gnat15Packages.gnatprove (together with gnat15 and gnat15Packages.gprbuild) instead.
```
The suggested version is computed from the packaged spark2014 sources, so the message stays correct when FSF 16 is added. A plain `throw` instead of `null` does not work: `ci/eval/pre-eval.nix` does not catch errors from attributes of the package sets it recurses into, so Nixpkgs would fail to evaluate in CI.

Packaging GNATprove FSF 16 (branch `fsf-16` of AdaCore/spark2014) is left for a follow-up.

Checked on x86_64-linux with `nix-instantiate`:

- No rebuilds: the `drvPath`s of `gnat{13,14,15}Packages.gnatprove` are identical to master (x86_64-linux and aarch64-darwin).
- `gnatprove` and `gnat16Packages.gnatprove` refuse to evaluate with the message above. With the problem set to `"ignore"`, `gnat16Packages.gnatprove.drvPath` still evaluates.
- A minimal NixOS configuration with `environment.systemPackages = [ pkgs.gnatprove ]` gives the new error instead of the `is not of type 'package'` one.
- `ci/eval/pre-eval.nix` (the CI invocation, `eval-system x86_64-linux`) succeeds and now lists `gnat16Packages.gnatprove` and `gnatprove`.
- `treefmt` from `ci/` reports no changes.

AI disclosure: the change, commit message and this description were drafted with Claude Code (Claude Opus 5.5; an earlier draft used Claude Fable 5.1) and reviewed by me before submission. The commit carries `Assisted-by:` trailers.

cc @jiegec (gnatprove maintainer)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574045
base-commit: 3f5d7d0493df478640c2ec410601b55b5d30f2bb
