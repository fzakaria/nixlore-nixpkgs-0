From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cvc5: make the JDK conditional on javaBindings
Date: Mon, 26 Oct 2026 00:28:58 +0000
Message-ID: <579032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579032
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cvc5 had `jdk` in `buildInputs` unconditionally, but only uses it when `BUILD_BINDINGS_JAVA` is on. That option defaults to off and nixpkgs never set it, so every cvc5 build depended on a JDK it didn't use.

This adds `javaBindings ? false` and puts the JDK in `nativeBuildInputs` only when it is set. `jdk` stays a plain argument: `callPackage` always supplies it, and Nix does not evaluate it unless `javaBindings` is set, so it needs no `null` default or assert. `javac` and `java` run at build time. The JDK's setup hook also exports `JAVA_HOME` from whichever input list holds it, so the JDK has to be one the build machine can run. The bindings keep cvc5's install layout, with the jar in `share/java` and `libcvc5jni.so` in `lib`, because the installed `cvc5JavaTargets.cmake` finds the jar by a relative path.

Tested on x86_64-linux:
- Default: `make check` passes 4349 of 4349, and the derivation and output reference no JDK. The build closure goes from 1728 derivations to 894.
- `javaBindings = true`: 4356 of 4356 pass; the extra 7 are the Java API tests.
- Dependents: `isabelle.cvc5`, `sbv`, `crackNum`, `grisette`, `linearEqSolver` and `key` all build.
- `isabelle` fails the same way on master: its bundled z3 segfaults in `HOL-SMT_Examples`. That is unrelated to this PR.

Rebuilds: 9 Linux packages. aarch64 and Darwin were evaluated but not built. Static Java bindings are untested. #567785 touches the same file.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Ran `nixpkgs-review` on this PR.
- [ ] Follows the [automation/AI policy].
- [ ] Fits [CONTRIBUTING.md].

[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

Prepared with Claude Code (Claude Opus 5.5).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579032
base-commit: 45a8004dff5c9d8f2fd761f719187fc07c4e7913
