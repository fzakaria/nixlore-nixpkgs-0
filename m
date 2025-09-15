From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 15 Sep 2025 14:19:33 +0000
Message-ID: <442910.rc2349171547@nixpkgs.nixlore.dev>
In-Reply-To: <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev> <442910.patch.dbc8bbd921c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#discussion_r2349171547
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nextcloud/build-nextcloud-app.nix b/pkgs/build-support/nextcloud/build-nextcloud-app.nix
> @@ -0,0 +1,179 @@
> [...]
> +        installed_packages =
> +          (builtins.fromJSON (builtins.readFile "${assets}/vendor/composer/installed.json")).packages;
> +      in
> +      if
> +        # Just ignore the assets, if no dependencies were installed (e.g. only dev dependencies declared in composer.json).
> +        # bamarni/composer-bin-plugin is basically a dev dependency and doesn't need to be available at runtime, but must be installed as a real dependency, so it can be filtered away.
> +        builtins.length (
> +          builtins.filter (package: package.name != "bamarni/composer-bin-plugin") installed_packages

Are apps that don't need composer expected to only require this? Wouldn't it make more sense to check if only require-dev is used in composer.json or something like that?
