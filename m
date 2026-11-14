From: "r33drichards" <r33drichards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lisp-modules: fix writes to read-only sources in 13 systems
Date: Sat, 14 Nov 2026 04:24:43 +0000
Message-ID: <587958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587958
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Lisp systems generate files relative to their ASDF source directory while loading. The default registry points them at the read-only Nix store, so CI generation, documentation generation, or CFFI test-library compilation fails with permission errors.

For the affected systems, register the unpacked source tree before the dependency registry in preBuild. A local helper keeps this opt-in; the default builder and unrelated packages are unchanged.

Changed systems: `cffi-tests`, `cl-geocode`, `cl-brewer-ci`, `_40ants-logging-ci`, `cl-gendoc-docs`, `checkl-docs`, `_40ants-doc-plantuml-ci`, `_40ants-plantuml-ci`, `_40ants-routes-ci`, `_40ants-slynk-ci`, `cl-info-ci`, `cl-prevalence-ci`, `cl-plus-ssl-osx-fix-ci`.

Found through the [Nixpkgs failure dashboard](https://nfd.1l.is/) during the Hydra Zero build hackathon. For example, cffi-tests previously attempted to create `tests/libtest-*.o` in the store, and CI systems attempted to write `.github/workflows/*.yml` there.

## Things done

- [x] Built all 13 systems on aarch64-linux with `nix-build -A sbclPackages.<name> --argstr system aarch64-linux --no-out-link`.
- [x] Built all 13 systems on aarch64-darwin.
- [x] `nixfmt --check` and `git diff --check`.
- [ ] x86_64-linux build.
- [ ] nixpkgs-review.

These checks load and compile the systems; they do not run their runtime test suites.

AI assistance: OpenAI Codex (GPT-6) assisted with diagnosis, implementation, build validation, and this description. Opened as a draft for contributor review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587958
base-commit: c229862d3acc8d00edce49b7779a10e3d9784013
