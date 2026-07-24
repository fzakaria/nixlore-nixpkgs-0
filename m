From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Fri, 24 Jul 2026 02:19:20 +0000
Message-ID: <513735.r4769653540@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#pullrequestreview-4769653540
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adjusts several ML-related Python packages (notably Triton/Unsloth/Xformers) to improve buildability and correctness on Darwin aarch64, while aligning platform-specific dependencies and build flags with upstream expectations.

**Changes:**
- Add an xformers test patch to avoid unsupported fatal-signal stack trace handlers on macOS/Windows.
- Extend Triton packaging for Darwin and adjust Darwin linker flag handling; make `gpuCheck`’s CUDA dependencies conditional.
- Add Darwin OpenMP runtime dependency for cut-cross-entropy and make `triton-llvm`’s PFM dependency optional.

### Reviewed changes

Copilot reviewed 7 out of 7 changed files in this pull request and generated 4 comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/development/python-modules/xformers/guard-fatal-signal-handler.patch | Guards a torch fatal-signal handler behind platform/attribute checks. |
| pkgs/development/python-modules/xformers/default.nix | Applies the new xformers patch during the Nix build. |
| pkgs/development/python-modules/unsloth/default.nix | Disables unsloth on Python ≥ 3.15 (proposed in PR). |
| pkgs/development/python-modules/unsloth-zoo/default.nix | Disables unsloth-zoo on Python ≥ 3.15 (proposed in PR). |
| pkgs/development/python-modules/triton/default.nix | Adds Darwin-specific CMake substitutions, adjusts `gpuCheck`, and expands platforms to include Darwin. |
| pkgs/development/python-modules/cut-cross-entropy/default.nix | Adds a Darwin-only OpenMP runtime dependency. |
| pkgs/by-name/tr/triton-llvm/package.nix | Makes `libpfm` optional via `enablePFM` (Linux-only by default). |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
