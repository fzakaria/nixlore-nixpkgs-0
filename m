From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Wed, 01 Apr 2026 00:16:07 +0000
Message-ID: <497465.c4166536406@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4166536406
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The April 1 hash mismatch report was real, but the replacement hash from that failed build was for a broken `node_modules` tree.

What was actually wrong:
- the generalized `bun install` refactor was producing an almost-empty fixed-output `node_modules` output
- that in turn made `configurePhase` lose the vendored `node-pty` path

Fix:
- restore the explicit `bun install` invocation with the proven `--filter ./...` arguments
- keep the fixed-output hash at `sha256-P0d3HT9I0+AgpXEuOTh9mESrPxQYB4E6ObsDYWrinuY=` because that is the hash of the full, working tree

Validation:
- `nix build -L .#t3code`
- install-time `versionCheckHook` still passes

I force-pushed the amended single-commit branch just now.
