From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.wtforms: 3.2.1 -> 3.3.2
Date: Wed, 09 Dec 2026 15:39:17 +0000
Message-ID: <578423.rc4859139924@nixpkgs.nixlore.dev>
In-Reply-To: <578423.rc4858995340@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev> <578423.rc4858995340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423#discussion_r4859139924
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209153917.CDmYRgZGoc1bRBgvaNz58SvzyvD2Of5_RB_A1BjnFmI@z>

> diff --git a/pkgs/by-name/pg/pgadmin4/package.nix b/pkgs/by-name/pg/pgadmin4/package.nix
> @@ -27,7 +27,23 @@ let
> [...]
>    # this also makes potential future overrides easier
> -  pythonPackages = python3.pkgs.overrideScope (final: prev: { });
> +  pythonPackages = python3.pkgs.overrideScope (
> +    final: prev: {
> +      # Flask 5.9.4 is not yet compatible with pgadmin <= 9.19
> +      # see https://github.com/pgadmin-org/pgadmin4/pull/10933/changes/5d2b52b508d2f29ced846a550a983e94cbfc4afe
> +      flask-security = prev.flask-security.overridePythonAttrs (oldAttrs: {
> +        version = "5.8.4";

If we don't update `flask-security` , it will fail with the newer `wtforms`.  This will break downstream packages, like `pgadmin4`.

IMHO it makes more sense to update it here (so it build again with the newer `wtforms`), fix `pgadmin4` and remove the override once a newer version of `pgadmin4` is released. 

`pgadmin4` is a leaflet package and will do no harm to the python ecosystem with its override.
