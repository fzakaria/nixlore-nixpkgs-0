From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.0.0
Date: Thu, 07 May 2026 06:53:32 +0000
Message-ID: <517564.r4241740289@nixpkgs.nixlore.dev>
In-Reply-To: <517564@nixpkgs.nixlore.dev>
References: <517564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517564#pullrequestreview-4241740289
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces SJMCL, a Tauri-based Minecraft launcher, to nixpkgs via the `pkgs/by-name/` structure, including a wrapped package intended to provide runtime dependencies (JDKs, libraries, and helper programs).

**Changes:**
- Added `sjmcl-unwrapped` built from the upstream GitHub release using `rustPlatform.buildRustPackage` + `cargo-tauri.hook` and vendored npm deps.
- Added `sjmcl` wrapper using `symlinkJoin` + `wrapGAppsHook3` to set up PATH and Linux runtime library/program environment for launching Minecraft.
- Added a new maintainer entry (`mx6436`) to the maintainer list.

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated 7 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/sj/sjmcl/package.nix | Adds the wrapped SJMCL derivation that sets up JDK discovery and Linux runtime env via GApps wrapping. |
| pkgs/by-name/sj/sjmcl-unwrapped/package.nix | Adds the unwrapped Tauri/Rust build from source, including Cargo + npm dependency pinning. |
| maintainers/maintainer-list.nix | Registers `mx6436` as a nixpkgs maintainer for package ownership. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
