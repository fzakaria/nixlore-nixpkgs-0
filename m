From: "ArikRahman" <ArikRahman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] jank: init at 0.1.0
Date: Sat, 18 Jul 2026 04:18:08 +0000
Message-ID: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package that successfully builds on NixOS into the result folder with working REPL.

Confirm the package works with strictDeps and structuredAttrs. Also works on MacOS on an M2 chip.

Additionally, used built-in health check:
```
~/Documents/jj/nixpkgs> ./result/bin/jank check-health
─ system ───────────────────────────────────────────────────────────────────────────────────────────
─ ✅ operating system: linux
─ ✅ default triple: x86_64-unknown-linux-gnu

─ jank install ─────────────────────────────────────────────────────────────────────────────────────
─ ✅ jank version: jank-0.1-alpha
─ ✅ jank resource dir: ../lib/jank/0.1
─ ✅ jank resolved resource dir: /nix/store/1k4l445gqbyqfwqgy3y1bnw92irr373r-jank-unstable-0.1-alpha-2026-05-22/bin/../lib/jank/0.1 (found)
─ ✅ jank user cache dir: /home/arik/.cache/jank/x86_64-unknown-linux-gnu-59ca8112712f2aff60d4783cd69118342d54e3049479948477b3f76a069525ba (not found)

─ clang install ────────────────────────────────────────────────────────────────────────────────────
─ ✅ configured clang path: /nix/store/5vnqv7z65pp1wqlbhmfjb8hgz3zapzly-clang-wrapper-22.1.5/bin/clang++ (found)
─ ✅ configured clang resource dir: /nix/store/5vnqv7z65pp1wqlbhmfjb8hgz3zapzly-clang-wrapper-22.1.5/resource-root (found)

─ jank runtime ─────────────────────────────────────────────────────────────────────────────────────
Note: Looks like your first run with these flags. Building pre-compiled header… done!
─ ✅ jank runtime initialized
─ ✅ jank pch path: /home/arik/.cache/jank/x86_64-unknown-linux-gnu-59ca8112712f2aff60d4783cd69118342d54e3049479948477b3f76a069525ba (found)
─ ✅ jank can jit compile c++
─ ✅ jank can aot compile working binaries

─ support ──────────────────────────────────────────────────────────────────────────────────────────
If you're having issues with jank, please either ask the jank community on the Clojurians Slack or report the issue on Github.
```
## Things done

- Built on platform:
  - [ ✅  ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ✅ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ✅ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ✅ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ✅ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543118
base-commit: 31cd72fdba8fa052e437ce7e6879c4fe62def10f
