From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: Use release channel
Date: Wed, 10 Jun 2026 12:31:22 +0000
Message-ID: <519431.r4467766575@nixpkgs.nixlore.dev>
In-Reply-To: <519431@nixpkgs.nixlore.dev>
References: <519431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519431#pullrequestreview-4467766575
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates the Nix build for Zotero to use the upstream build scripts and adds a macOS-specific patch to fix x86_64-related channel preference handling.

**Changes:**
- Added a new patch to adjust `strings` invocation on macOS (`-arch all`) to support x86_64.
- Reworked `buildPhase` to use `prepare_build` + `app/build.sh` instead of `dir_build`.
- Introduced a helper (`zoteroArch`) to map Nix platform CPU names to Zotero’s expected arch identifiers.

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/zo/zotero/package.nix | Switches build logic to upstream build scripts; adds a new patch; introduces arch mapping helper. |
| pkgs/by-name/zo/zotero/fix-x86_64-darwin.patch | Ensures `strings` inspects the correct architecture slices on macOS. |
| pkgs/by-name/zo/zotero/avoid-git.patch | Removes the previous `dir_build` git-hash override hunk (since `dir_build` is no longer used). |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
