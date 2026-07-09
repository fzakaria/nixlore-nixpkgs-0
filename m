From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: fix build by disabling UPDATE_DEPS
Date: Thu, 09 Jul 2026 17:58:05 +0000
Message-ID: <540072.r4665505857@nixpkgs.nixlore.dev>
In-Reply-To: <540072@nixpkgs.nixlore.dev>
References: <540072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540072#pullrequestreview-4665505857
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Disables Vulkan-ValidationLayers’ `UPDATE_DEPS` CMake option in the Nix derivation to prevent build-time dependency fetching (via `git`) and keep the build hermetic, relying on Nix-provided `buildInputs` instead.

**Changes:**
- Add `-DUPDATE_DEPS=OFF` to `cmakeFlags` to avoid running `update_deps.py` (and invoking `git`).
- Document the rationale inline in the derivation.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
