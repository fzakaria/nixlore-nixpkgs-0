From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak-config-cli: move to top-level package
Date: Mon, 30 Mar 2026 08:23:16 +0000
Message-ID: <504480.c4153181333@nixpkgs.nixlore.dev>
In-Reply-To: <504480@nixpkgs.nixlore.dev>
References: <504480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504480#issuecomment-4153181333
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jefferyoo @anish 👋

Just a heads-up that this PR was cleaned up — it originally had unrelated GNOME 50 commits in the branch which inflated the rebuild count to 23k. That's been fixed; the branch now contains exactly one commit.

**Why this is low-risk:**
- **1 package rebuilt** (linux + darwin) — nothing downstream depends on `keycloak-config-cli`
- **No logic changes** — same `src`, same `mvnHash`, same version (`6.4.0`). The derivation produces an identical output
- **Pure structural move**: `pkgs.keycloak.plugins.keycloak-config-cli` → top-level `pkgs.keycloak-config-cli`
- `pkgs.keycloak.plugins` passthru is untouched — existing users aren't broken
- Adds `makeWrapper` (proper `$PATH` binary), `meta.mainProgram`, `meta.platforms`, `passthru.updateScript` — all additive

nixpkgs-review already built it successfully (thanks to @ap-1's approval). Happy to address any feedback!

If you're satisfied, you can merge with: `@NixOS/nixpkgs-merge-bot merge`
