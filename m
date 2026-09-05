From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry: 2.4.1 -> 2.4.2
Date: Sat, 05 Sep 2026 13:45:15 +0000
Message-ID: <557910.rc3940801463@nixpkgs.nixlore.dev>
In-Reply-To: <557910.patch.4509f65e1cfe@nixpkgs.nixlore.dev>
References: <557910@nixpkgs.nixlore.dev> <557910.patch.4509f65e1cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557910#discussion_r3940801463
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
> @@ -37,11 +37,11 @@ let
> [...]
>    plugins =
>      ps: with ps; {
> +      poeblix = callPackage ./plugins/poeblix.nix { };
>        poetry-audit-plugin = callPackage ./plugins/poetry-audit-plugin.nix { };
>        poetry-plugin-export = callPackage ./plugins/poetry-plugin-export.nix { };
>        poetry-plugin-up = callPackage ./plugins/poetry-plugin-up.nix { };
>        poetry-plugin-migrate = callPackage ./plugins/poetry-plugin-migrate.nix { };
> -      poetry-plugin-poeblix = callPackage ./plugins/poetry-plugin-poeblix.nix { };

Perhaps this should now throw or just be aliased in case this is used somewhere outside of nixpkgs. I have found one use using a naive GitHub code search: https://github.com/annie444/NixOS/blob/79a1a495e6b7af7c829ce0c7d1b30f5199a2a0d6/home-manager/annie/pkgs.nix#L102
