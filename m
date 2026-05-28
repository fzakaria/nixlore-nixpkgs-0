From: "mplibunao" <mplibunao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghui: vendor package-lock.json and auto-regenerate via nix-update
Date: Thu, 28 May 2026 12:45:57 +0000
Message-ID: <518359.c4564096770@nixpkgs.nixlore.dev>
In-Reply-To: <518359@nixpkgs.nixlore.dev>
References: <518359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518359#issuecomment-4564096770
X-GitHub-Login: mplibunao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kubukoz

Pushed the restructure (force-push on the branch — replaces the cacert approach, which is no longer needed since the in-FOD `npm install --package-lock-only` step is gone).

What changed:

- `pkgs/by-name/gh/ghui/package-lock.json` is now vendored, generated via `nix-update --generate-lockfile` itself (not host npm) — so the committed bytes are exactly what the update bot will reproduce.
- `package.nix` mirrors the eslint vendored-lockfile pattern: `postPatch` copies the lockfile in; the explicit `fetchNpmDeps` block is gone; `npmDepsHash` is pinned; `passthru.updateScript` uses `extraArgs = [ "--generate-lockfile" ]`.
- The `@ghui/keymap` workspace dep is no longer rewritten to `file:` (that's what forced regeneration). Instead, the workspace symlink is restored after `npm prune --omit=dev`.

**Drift gate passes locally** — a second `nix-update --generate-lockfile` run produces a byte-identical lockfile (`git diff` empty), so the committed file is what r-ryantm will reproduce.

Tested on aarch64-darwin; `postInstallCheck` (`await import("@ghui/keymap")`) passes. Requesting cross-platform: `@ofborg build ghui`

---

🤖 Drafted with assistance from Claude (Anthropic) — restructure verified locally; cross-platform pending @ofborg.
