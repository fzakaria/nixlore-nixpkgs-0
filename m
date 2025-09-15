From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 13:28:02 +0000
Message-ID: <442910.rc2348999385@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2348999385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nextcloud/build-nextcloud-app.nix b/pkgs/build-support/nextcloud/build-nextcloud-app.nix
> @@ -0,0 +1,179 @@
> [...]
> +    ${lib.optionalString (
> +      npmAssets != null && builtins.pathExists "${npmAssets}/js"
> +    ) "ln -s ${npmAssets}/js $out/js"}
> +    ${lib.optionalString (
> +      npmAssets != null && builtins.pathExists "${npmAssets}/css"
> +    ) "ln -s ${npmAssets}/css $out/css"}
> +    ${lib.optionalString (composerAssets != null) "ln -s ${composerAssets}/vendor $out/vendor"}
> +  '';

meta is missing
