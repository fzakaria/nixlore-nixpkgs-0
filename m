From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 14:15:06 +0000
Message-ID: <442910.rc2349154080@nixpkgs.nixlore.dev>
In-Reply-To: <442910.rc2349000201@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.rc2349000201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2349154080
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nextcloud/build-nextcloud-app.nix b/pkgs/build-support/nextcloud/build-nextcloud-app.nix
> @@ -0,0 +1,179 @@
> [...]
> +          "l10n"
> +          "templates"
> +        ]
> +    )}
> +    ${lib.concatStringsSep "\n" (map (entry: "cp -r ${entry} $out") extraFiles)}
> +
> +    ${lib.optionalString (
> +      npmAssets != null && builtins.pathExists "${npmAssets}/js"

I'm pretty sure it does, yes.
