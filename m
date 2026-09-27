From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_19: 19beta3 -> 19beta4
Date: Sun, 27 Sep 2026 19:33:34 +0000
Message-ID: <566393.rc4116647440@nixpkgs.nixlore.dev>
In-Reply-To: <566393.rc4115307784@nixpkgs.nixlore.dev>
References: <566393@nixpkgs.nixlore.dev> <566393.rc4115307784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566393#discussion_r4116647440
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgactive.nix b/pkgs/servers/sql/postgresql/ext/pgactive.nix
> @@ -45,6 +45,9 @@ postgresqlBuildExtension (finalAttrs: {
>    };
>  
>    meta = {
> +    broken = lib.warnIf (
> +      finalAttrs.version != "2.1.9"
> +    ) "Is postgresql19Packages.pgactive still broken?" (lib.versionAtLeast postgresql.version "19");
>      description = "Active-active Replication Extension for PostgreSQL";

makes sense, dropped that commit!
