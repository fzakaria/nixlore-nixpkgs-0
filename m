From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/documenso: init module
Date: Sun, 23 Nov 2025 04:20:32 +0000
Message-ID: <458221.rc2553764008@nixpkgs.nixlore.dev>
In-Reply-To: <458221.patch.7ce2f05b5072@nixpkgs.nixlore.dev>
References: <458221@nixpkgs.nixlore.dev> <458221.patch.7ce2f05b5072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458221#discussion_r2553764008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/documenso.nix b/nixos/modules/services/web-apps/documenso.nix
> @@ -0,0 +1,204 @@
> [...]
> +        description = "Database user.";
> +      };
> +
> +      url = lib.mkOption {
> +        type = lib.types.str;
> +        default = "postgres://${config.services.documenso.database.user}@localhost/${config.services.documenso.database.name}?host=/run/postgresql";
> +        defaultText = lib.literalExpression ''
> +          "postgres://documenso@localhost/documenso?host=/run/postgresql";

Either we change the default string to this or use the variables escaped here, too.
