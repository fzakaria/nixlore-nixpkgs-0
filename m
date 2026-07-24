From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: write install.Lock into $out
Date: Fri, 24 Jul 2026 13:17:56 +0000
Message-ID: <545237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545237
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`roslyn-copilot`'s `postFetch` writes `install.Lock` with a **relative path**, so the marker never reaches the output.

`fetchzip` runs a package's `postFetch` with cwd = `$TMPDIR/unpack`, and with the default `stripRoot = true` it has already moved the payload to `$out` by that point — leaving that directory empty. `touch install.Lock` therefore creates a file in the build tree which is discarded, and the fetch output keeps matching its pinned hash. The extension ships `.roslynCopilot/` containing only the DLL.

That matters because the extension's runtime-dependency installer treats a component as installed only when `<installPath>/install.Lock` exists. Without it, `.roslynCopilot` is considered not-installed, so on activation the installer tries to `touch .roslynCopilot/install.Begin`. On a read-only store (VS Code with `mutableExtensionsDir = false`) that fails with `EROFS` and the extension reports ".NET debugging will not be enabled".

Writing the marker into `$out` changes the fetch output, hence the new hash.

Before:
```console
$ ls result/share/vscode/extensions/ms-dotnettools.csharp/.roslynCopilot/
Microsoft.VisualStudio.Copilot.Roslyn.LanguageServer.dll
```
After:
```console
$ ls result/share/vscode/extensions/ms-dotnettools.csharp/.roslynCopilot/
install.Lock  Microsoft.VisualStudio.Copilot.Roslyn.LanguageServer.dll
```
The scope is deliberately narrow. Making `fetchzip` `cd "$out"` before running `postFetch` would fix this class of mistake generally, but it would silently change behaviour for every package whose `postFetch` relies on the current cwd — and a grep of `postFetch` blocks across Nixpkgs found this to be the only relative-path *content* write; the other hits are deliberate scratch use (`$GNUPGHOME`, `$TMPDIR/…`, `unpackDir`). So this fixes the caller rather than the contract.

Found while carrying a downstream overlay that worked around the missing marker; the overlay can be dropped once this lands.

Disclosure: this pull request summary was written with assistance from Claude Code (Claude Opus 4.8). The change itself carries an `Assisted-by:` trailer per the automation/AI policy.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545237
base-commit: 27f3979cd62db18252d5c51c081ad861447a6efe
