From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] magpie: init at 0.1.4972
Date: Fri, 27 Nov 2026 17:00:13 +0000
Message-ID: <594262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594262
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [magpie](https://usemagpie.ai/), a local gateway that picks the model for each AI coding agent.
`magpie` is the desktop application; `magpie-cli` is the same program without the GUI.

`pkgs.magpie` used to throw after Budgie's window manager was removed. This drops the alias so the
name can serve this program, and the 27.05 release notes record the reuse. **This needs a
reviewer's explicit agreement**, because the name belonged to a different project.

Supersedes #575839, whose review asked for `versionCheckHook`, `makeDesktopItem`/`copyDesktopItems`
and less wrapping. No patch is needed now: upstream detects a Nix store path and leaves updating to
the package manager, and writes its autostart and desktop entries through `MAGPIE_EXECUTABLE`. The
expression is based on that PR, but its author is not added to `meta.maintainers`: that field means
answering for the package's future breakage, which should not be assigned without consent.

The package is Linux-only. The macOS app bundle, codesigning and minimum-version handling are left
to a follow-up PR by anyone who wants them. The GUI links GTK 4 and WebKitGTK 6, the default Wails
backend, while upstream's release binaries use GTK 3 for older distributions. Both attributes build
on x86_64-linux and `versionCheckHook` runs each binary; `passthru.updateScript` covers upstream's
frequent releases.

Prepared with Codex CLI 0.171.0 (model DeepSeek-V4.1-Flash); reviewed before submission.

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
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594262
base-commit: b08860896bf46b752d1895eff44354886388b85a
