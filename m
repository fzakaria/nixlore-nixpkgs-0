From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] john: split out *2john scripts into john-data
Date: Mon, 18 May 2026 15:42:00 +0000
Message-ID: <521623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521623
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splits the interpreted `*2john` conversion scripts out of the core `john` package into a separate **`john-data`** package (#522355), mirroring the split done by Debian and [Kali](https://www.kali.org/tools/john/). This keeps the large python/perl runtime closure those scripts need out of the core package; `john` now ships only the binary and the compiled C helpers.

Rebased onto current `master` after #530092 - `john` is now based on `1.9.0-Jumbo-1-unstable-2026-06-07`. The original "fix the source hash / drop `-std=gnu17`" rationale no longer applies; this is now purely the split + cleanup.

Changes (the `john` side):

- Stop installing the interpreted `*.py` / `*.pl` scripts here; they move to the new `john-data` package (#522355), dropping the python/perl propagated closure and the `wrapPython` / `makeWrapper` machinery that only existed to wrap them.
- Drop unused `buildInputs` (`nss`, `nspr`, `libkrb5`, `re2`) and the redundant explicit `gcc`; the build only uses `$CC` and the supported-format set is unchanged.
- Symlink `etc/john/rules` -> `share/john/rules` so `john.conf`'s `.include <rules/*.rule>` directives resolve (e.g. `--rules=best64`).
- Add `mag1cbyt3s` as maintainer.

Related: #81418 (NixOS for pentesting). Follow-up package: #522355 - stacked on this PR, so **merge this first**.

Verified: `nix-build -A john --no-out-link` succeeds; `john --test=0` passes (`raw-md5`/`bcrypt`/`sha512crypt`); `--rules=best64` resolves; **456** formats supported; no python/perl in the runtime closure; no other nixpkgs package references the removed scripts.

_Disclosure: this PR was prepared with AI assistance, per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy); all changes were reviewed and verified by the maintainer._

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Ran `nixpkgs-review` on this PR.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521623
base-commit: 760e7ee2cb4673a2cb04ec0c0ab136cc00c582d4
