From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 14:18:37 +0000
Message-ID: <442910.rc2349167191@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2349167191
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nextcloud/build-nextcloud-app.nix b/pkgs/build-support/nextcloud/build-nextcloud-app.nix
> @@ -0,0 +1,179 @@
> [...]
> +          installPhase = ''
> +            mkdir $out
> +            declare -g composerVendor
> +            cp -r "''${composerVendor}/." $out
> +          '';
> +        });
> +        installed_packages =
> +          (builtins.fromJSON (builtins.readFile "${assets}/vendor/composer/installed.json")).packages;

This is another source for IFD, btw.
