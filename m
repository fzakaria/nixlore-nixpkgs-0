From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 02 Mar 2026 08:09:57 +0000
Message-ID: <452306.r3874659359@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#pullrequestreview-3874659359
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the LLVM Flang Fortran toolchain packaging to include the new `flang-rt` runtime and adjusts `cc-wrapper`/toolchain plumbing so Flang can be used as a wrapped compiler in nixpkgs (including handling Flang’s `-fc1` mode).

**Changes:**
- Update `flang` packaging to include `flang-rt` sources and export language capability passthru flags for `cc-wrapper`.
- Add a new `flang-rt` derivation (runtime library) and wire it into the LLVM toolchain set.
- Extend `cc-wrapper` to recognize `-fc1` as `cc1`-like and add initial Fortran wrapper support for `flang`.

### Reviewed changes

Copilot reviewed 6 out of 6 changed files in this pull request and generated 4 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/development/compilers/llvm/common/flang/default.nix | Adds `flang-rt` to the extracted monorepo source and exports `passthru.lang*` fields for wrapper behavior. |
| pkgs/development/compilers/llvm/common/flang-rt/default.nix | Introduces the `flang-rt` runtime build from LLVM runtimes. |
| pkgs/development/compilers/llvm/common/default.nix | Adds `flang-unwrapped`, `flang-rt`, and a Flang adapter wrapper; wires wrapped `flang` to include runtime libs. |
| pkgs/development/compilers/llvm/common/clang/default.nix | Explicitly marks clang as providing C and C++. |
| pkgs/build-support/cc-wrapper/default.nix | Updates Fortran wrapping logic to optionally wrap `flang`; adjusts a libc++ flags condition to use `cc.langCC`. |
| pkgs/build-support/cc-wrapper/cc-wrapper.sh | Treats `-fc1` like `-cc1` to avoid injecting wrapper flags in that mode. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
