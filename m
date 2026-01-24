From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: better test and tmpdir resolution
Date: Sat, 24 Jan 2026 11:28:24 +0000
Message-ID: <481321.rc2724061844@nixpkgs.nixlore.dev>
In-Reply-To: <481321.rc2702802089@nixpkgs.nixlore.dev>
References: <481321@nixpkgs.nixlore.dev> <481321.rc2702802089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481321#discussion_r2724061844
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -36,7 +36,7 @@ in
>        type = types.submodule { freeformType = types.attrsOf (types.nullOr types.str); };
>        defaultText = lib.literalExpression ''
>          {
> -          HBOX_STORAGE_CONN_STRING = "file:///var/lib/homebox";
> +          HBOX_STORAGE_CONN_STRING = "file:///var/lib/homebox?no_tmp_dir=1";
>            HBOX_STORAGE_PREFIX_PATH = "data";
>            HBOX_DATABASE_DRIVER = "sqlite3";
>            HBOX_DATABASE_SQLITE_PATH = "/var/lib/homebox/data/homebox.db?_pragma=busy_timeout=999&_pragma=journal_mode=WAL&_fk=1";

Good Point. Should be fixed now.
