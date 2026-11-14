From: "r33drichards" <r33drichards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lisp-modules: fix test-system and clsql-cffi dependencies
Date: Sat, 14 Nov 2026 04:26:59 +0000
Message-ID: <587959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587959
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix ASDF loading of hamcrest-tests, cl-telegram-bot-tests, reblocks-file-server-tests, and clsql-cffi.

The package-inferred test systems need the 40ants ASDF system class and the dependencies of their primary libraries. Add both explicitly. hamcrest-tests also loads optional integrations that would otherwise compile inside the installed hamcrest source directory; register its unpacked source tree first to keep these writes in the build directory.

clsql-cffi enables the CLSQL CFFI feature, which makes CLSQL require cffi-uffi-compat. Include that Lisp dependency.

Found through the [Nixpkgs failure dashboard](https://nfd.1l.is/) during the Hydra Zero build hackathon. Initial errors included `Component "40ants-asdf-system" not found` and `Component CFFI-UFFI-COMPAT not found`.

## Things done

- [x] Built all four systems on aarch64-linux using `nix-build -A sbclPackages.<name> --argstr system aarch64-linux --no-out-link`.
- [x] Built all four systems on aarch64-darwin.
- [x] `nixfmt --check` and `git diff --check`.
- [ ] x86_64-linux build.
- [ ] nixpkgs-review.

These checks load and compile the test systems; they do not execute the test suites.

AI assistance: OpenAI Codex (GPT-6) assisted with diagnosis, implementation, build validation, and this description. Opened as a draft for contributor review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587959
base-commit: c229862d3acc8d00edce49b7779a10e3d9784013
