From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: force common system libs
Date: Thu, 26 Nov 2026 05:36:28 +0000
Message-ID: <592823.c7183640176@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823#issuecomment-7183640176
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a few cases the default tags are not covering, since a system library in `buildInputs` doesn't necessarily deselect the vendored dep.

- `enpass-cli`: lists system SQLCipher but uses `mutecomm/go-sqlcipher` with bundled LibTomCrypt and SQLite 3.20.1
- `siyuan`: selects the bundled SQLCipher path with `sqlcipher`, not `libsqlcipher`
- `pgroll`: lists `libpg_query` but uses the xataio fork's local PostgreSQL parser sources and headers
- `sqlc`: uses the pganalyze PostgreSQL parser on cgo builds
- `victoriametrics`, `victorialogs`: use `valyala/gozstd` on applicable cgo builds

To get the list, we can evaluate `goModules.outPath`, deduplicate by store path, and fetch `https://cache.nixos.org/<hash>.ls`, but would probably still have to build and inspect the linked outputs to determine what is actually used.
