From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: security patches of 2026-05-14
Date: Fri, 15 May 2026 07:07:50 +0000
Message-ID: <520239.c4457743063@nixpkgs.nixlore.dev>
In-Reply-To: <520239@nixpkgs.nixlore.dev>
References: <520239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520239#issuecomment-4457743063
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently breaks `postgresql_15` for me with this very strange error:

```
applying patch /nix/store/ipcrcsn4chil3dw70rijydkxspp2wdka-empty-pg-config-view-15+.patch
patching file src/backend/utils/misc/pg_config.c
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file src/backend/utils/misc/pg_config.c.rej
patching file src/test/regress/expected/sysviews.out
patching file src/test/regress/sql/sysviews.sql
```

The `pg_config.c` file has not been touched in 4 years and the patch should apply cleanly - yet it rejects the patch. I don't get it.
