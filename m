From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] n8n-nodes-carbonejs: 1.3.0 -> 1.3.1, add withLibreOffice
Date: Wed, 21 Oct 2026 10:58:44 +0000
Message-ID: <576786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576786
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!WARNING]
> **Blocked on an upstream release — draft on purpose.** Both hashes are `lib.fakeHash` because v1.3.1 does not exist yet; it depends on jreyesr/n8n-nodes-carbonejs#17 being merged and released. CI will fail until then. I'll fill the hashes in and mark this ready once the tag is cut.

### 1.3.0 -> 1.3.1: fixes PDF conversion

The "convert to PDF" operation is broken against any current LibreOffice. 1.3.0 locks carbone 3.5.5, whose `lib/converter.py` calls `unohelper.absolutize`; LibreOffice removed that function from `unohelper` years ago, so every conversion fails with:

```
AttributeError: module 'unohelper' has no attribute 'absolutize'
```

1.3.1 ships carbone 3.8.2, which dropped the call (jreyesr/n8n-nodes-carbonejs#17 is the lockfile refresh — `package.json` already allowed it via `^3.5.5`).

The failure was invisible: LibreOffice discovery works and the conversion factory starts normally, and carbone reports the python traceback through `debug()` only, so nothing reaches the n8n log — the node just hangs until the converter times out.

### `withLibreOffice`

carbone cannot use either LibreOffice binary nixpkgs ships as-is. It launches `soffice.bin` directly (deliberately, to avoid the `oosplash` parent so SIGKILL propagates), which exits immediately without the environment the wrapper sets up; and it drives that over a UNO pipe from a python helper, while `libreoffice.unwrapped.python` is a plain python3 with no UNO bindings on `sys.path`.

Until now the only way to use the operation was to build both shims yourself and put them on the PATH of whatever runs n8n. This builds them in the package and hands the directory to carbone's `detectLibreOffice()`, which accepts a list of directories to search, so nothing outside the package needs configuring — `services.n8n.customNodes = [ pkgs.n8n-nodes-carbonejs ]` is enough.

Off by default, because LibreOffice takes the closure from ~230MiB to ~2.6GiB and every other operation works without it.

### A test

Nothing exercised conversion before, which is why the `absolutize` breakage went unnoticed for so long. `passthru.tests.pdf-conversion` converts html to PDF through the public `carbone.convert()` API and checks the result really starts with `%PDF-`.

### Verification

I could not build v1.3.1, so I built this exact `package.nix` against the branch from jreyesr/n8n-nodes-carbonejs#17, which is what the release will contain:

- default: 280.5MiB closure, no LibreOffice in it, `converter.js` untouched, and zero `absolutize` call sites left in the vendored carbone (3.8.2)
- `withLibreOffice = true`: `passthru.tests.pdf-conversion` passes in the sandbox — `converted html to a 10683 byte PDF`
- against 1.3.0's carbone 3.5.5 the same conversion reached `factory 0 ready` and then died on the `AttributeError`, reproduced locally and on a deployed `services.n8n` host

Note for anyone copying this pattern: `libreoffice ? null` does **not** work here. `callPackage` supplies `pkgs.libreoffice` because the name exists in the package set, so the default is ignored and every build would silently pull in LibreOffice. Hence the separate `withLibreOffice` flag.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---

Automation disclosure: these changes, their commit messages and this pull request summary were produced with Claude Code (Claude Opus 5, `claude-opus-5`), which also ran the conversion tests quoted above. I reviewed the diff and the test results before submitting. See the `Assisted-by:` trailers on the commits.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576786
base-commit: 29e1c621ceb1ca550232c41ebdd4fbafbdccecf7
