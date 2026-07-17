From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: fix build on Darwin
Date: Fri, 17 Jul 2026 04:54:46 +0000
Message-ID: <542813.r4719425240@nixpkgs.nixlore.dev>
In-Reply-To: <542813@nixpkgs.nixlore.dev>
References: <542813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542813#pullrequestreview-4719425240
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Fixes `actual-server` builds on Darwin when upstream contains both `Themes` and `themes` and Nix’s case-collision handling breaks Vite’s theme CSS resolution.

**Changes:**
- Adds a Darwin-only `postPatch` workaround to restore the expected `themes` path.
- Copies the four theme CSS files next to `packages/desktop-client/src/style/theme.tsx` and rewrites inline imports to use the local copies.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
