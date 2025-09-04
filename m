From: "nkitagawa-venn" <nkitagawa-venn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql.pg_config: sysconfdir not pointing at NixOS configuration's postgresql.conf
Date: Thu, 04 Sep 2025 23:36:13 +0000
Message-ID: <436992.c3256382769@nixpkgs.nixlore.dev>
In-Reply-To: <436992@nixpkgs.nixlore.dev>
References: <436992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436992#issuecomment-3256382769
X-GitHub-Login: nkitagawa-venn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came across this issue as well.  It seems that there should be a symlink from `pg_config` to
`/nix/store/10fj12280sppcwf846lnh7v0cbd0cpvb-source/pkgs/servers/sql/postgresql/pg_config.sh`
(in my case).

My configuration (using Determinate `nix` on macOS):
- system: `"aarch64-darwin"`
- host os: `Darwin 24.6.0, macOS 15.6.1`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.30.2`
- channels(root): `"nixpkgs"` 25.05
- nixpkgs: `/nix/store/10fj12280sppcwf846lnh7v0cbd0cpvb-source/nixos/modules/misc/nixpkgs`

FWIW, the Homebrew package doesn't seem to do this correctly either - when I use the Homebrew `postgresql@17` package, I get a symlink called `/opt/homebrew/bin/pg_config-17`, which `psycopg` won't recognize either.
