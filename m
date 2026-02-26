From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_opencilk: init at 19.1.7 (OpenCilk v3.0)
Date: Thu, 26 Feb 2026 02:57:08 +0000
Message-ID: <494221.r3858130795@nixpkgs.nixlore.dev>
In-Reply-To: <494221@nixpkgs.nixlore.dev>
References: <494221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494221#pullrequestreview-3858130795
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds an OpenCilk-based LLVM package set (`llvmPackages_opencilk`) to nixpkgs, built from an assembled “monorepo” source and extending the clang wrappers to support `-fopencilk` via the Cheetah runtime and Cilk productivity tools.

**Changes:**
- Introduce `llvmPackages_opencilk` as a new LLVM package set entry and expose it in `all-packages.nix`.
- Add an OpenCilk monorepo source assembler and new packages `cheetah` and `cilktools`.
- Adjust shared LLVM packaging to be more tolerant of monorepo sources without `passthru`, and copy root LICENSE files needed by OpenCilk CMake.

### Reviewed changes

Copilot reviewed 10 out of 10 changed files in this pull request and generated 3 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Exposes `llvmPackages_opencilk` at top-level. |
| pkgs/development/compilers/llvm/default.nix | Registers the `opencilk` LLVM variant and threads `isOpenCilk` through the package set builder. |
| pkgs/development/compilers/llvm/common/tblgen.nix | Copies additional LICENSE files into reduced monorepo source for tblgen builds. |
| pkgs/development/compilers/llvm/common/opencilk-source.nix | Assembles OpenCilk sources from multiple GitHub repos into a monorepo-like layout. |
| pkgs/development/compilers/llvm/common/llvm/default.nix | Guards `passthru` usage and copies root LICENSE files into llvm source snapshot. |
| pkgs/development/compilers/llvm/common/default.nix | Adds `isOpenCilk` handling: merges Cheetah runtime/headers into clang resource root and wires `cheetah` into wrappers; defines `cheetah`/`cilktools` packages. |
| pkgs/development/compilers/llvm/common/compiler-rt/default.nix | Guards `passthru` usage for monorepo source snapshots. |
| pkgs/development/compilers/llvm/common/clang/default.nix | Guards `passthru` usage for monorepo source snapshots. |
| pkgs/development/compilers/llvm/common/cilktools/default.nix | New OpenCilk productivity tools derivation. |
| pkgs/development/compilers/llvm/common/cheetah/default.nix | New OpenCilk runtime (Cheetah) derivation. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
