From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sat, 10 Oct 2026 19:50:42 +0000
Message-ID: <569770.c6101534212@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6101534212
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@graham33 @delafthi Thanks for the feedback!

As suggested, I've pivoted this PR to package OpenCode 2 separately as `opencode2` and `opencode-desktop2` so users can run it side-by-side with v1 without breaking existing setups or Home Manager modules.

Summary of changes in this update:
- Kept `opencode` and `opencode-desktop` intact on v1 (`1.18.35`), resolving the merge conflict with master.
- Added `opencode2` and `opencode-desktop2` at release `2.0.26`.
- **JSON Schemas**: Restored schema generation (`bun --bun ./script/schema.ts cli.json`) and exported via `passthru.jsonschema` (including aliases for HM).
- **Database workaround**: Removed the legacy `opencode-stable.db` wrapper script.
- **Platform hashes**: Upstream now maintains `nix/hashes.json` in their repo with precomputed hashes for `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`, so matching their `nix/node_modules.nix` per-platform install makes version bumps straightforward.
- **Wayland**: Added `wayland` to `LD_LIBRARY_PATH` on Linux for OpenTUI clipboard image paste support.
- Added `opencode2` symlinks and shell completions.

Both packages build and pass tests locally (`x86_64-linux`). Ready for another review!
