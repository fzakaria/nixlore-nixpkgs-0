From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-backup: add pgdumpAllOptions
Date: Fri, 29 Aug 2025 20:15:44 +0000
Message-ID: <438371.rc2311105938@nixpkgs.nixlore.dev>
In-Reply-To: <438371.patch.82d2631e1c03@nixpkgs.nixlore.dev>
References: <438371@nixpkgs.nixlore.dev> <438371.patch.82d2631e1c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438371#discussion_r2311105938
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql.nix b/nixos/tests/postgresql/postgresql.nix
> @@ -65,7 +65,7 @@ let
>            services.postgresqlBackup = {
>              enable = true;
>              databases = lib.optional (!backupAll) "postgres";
> -            pgdumpOptions = "--restrict-key=ABCDEFGHIJKLMNOPQRSTUVWXYZ";
> +            pgdumpAllOptions = "--restrict-key=ABCDEFGHIJKLMNOPQRSTUVWXYZ";

We need to set both options here, because we have two tests, one with regular dump and one with dump all. Both need to be set to the same key.
