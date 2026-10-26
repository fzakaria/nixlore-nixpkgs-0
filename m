From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: parameterise sql setup script
Date: Mon, 26 Oct 2026 23:20:40 +0000
Message-ID: <578260.rc4383551734@nixpkgs.nixlore.dev>
In-Reply-To: <578260.patch.7e4cc28c0f7a@nixpkgs.nixlore.dev>
References: <578260@nixpkgs.nixlore.dev> <578260.patch.7e4cc28c0f7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578260#discussion_r4383551734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -235,6 +266,17 @@ in
>        createDB = mkEnableOption "the automatic creation of the database for immich" // {
>          default = true;
>        };
> +      setupSQL = mkOption {
> +        type = types.path;
> +        readOnly = true;
> +        default = immichPostgresSetupSQL;
> +        defaultText = lib.literalMD "the generated immich PostgreSQL setup SQL";

What's wrong with displaying the actual SQL?
EDIT: Never mind, it's the path, not the SQL.
