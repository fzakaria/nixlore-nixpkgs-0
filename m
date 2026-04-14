From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 14 Apr 2026 22:49:43 +0000
Message-ID: <497465.c4247702812@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4247702812
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed the April 14 review in the existing single commit and rebased onto current `origin/master`.

Changes:
- removed the cross-compilation-specific `buildPackages` wiring and install-check gating
- removed the downstream package.json version rewrites and dropped `versionCheckHook`
- removed the no-op desktop resource path patch
- documented the Bun normalization helpers and switched `meta.mainProgram` to `t3code-desktop`

Validation:
- `nix build -L .#t3code`

One remaining upstream quirk after removing the downstream version rewrites: `./result/bin/t3code --version` still reports the upstream embedded CLI version (`t3 v0.0.14`) until that is fixed upstream.

Current PR head: `ea6246af8f4268751fd95621d913e4f58129be4b`
