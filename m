From: "kewiechecki" <kewiechecki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: fix build when config.st.conf is set
Date: Wed, 07 Oct 2026 12:35:12 +0000
Message-ID: <571283.c6038019442@nixpkgs.nixlore.dev>
In-Reply-To: <571283@nixpkgs.nixlore.dev>
References: <571283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571283#issuecomment-6038019442
X-GitHub-Login: kewiechecki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @qusic (maintainer), @KAction (author of #556392)

Note on the empty eval diff: `conf` defaults to `null`, so the changed fragment evaluates to `""` for every attribute in the tree. Hence 0 rebuilds and the skipped `Eval / report` — CI structurally can't exercise this path, since it only triggers when a user sets `config.st.conf`.

Verified locally on `x86_64-linux`, against master at f811c4ba4157:

- `nix-build -E 'with import ./. { config.st.conf = builtins.readFile ./st-config.h; }; st'` — fails on master in `patchPhase` with `cp: unrecognized option '--replace-fail'`, builds with this patch
- `nix-build -A st` — builds (unaffected, `conf == null`)
- `nix-build -A pkgsStatic.st` — builds, `statically linked`, confirming the fix from #556392 still holds with the newline added
- `pkgsStatic.st` with `config.st.conf` set — builds; this combination was broken before as well

`nixfmt --check` on the changed file is clean.
