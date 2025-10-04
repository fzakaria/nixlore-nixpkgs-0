From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimai: fix bundled assets missing
Date: Sat, 04 Oct 2025 17:48:46 +0000
Message-ID: <442987.rc2404112605@nixpkgs.nixlore.dev>
In-Reply-To: <442987.patch.1422ed88014e@nixpkgs.nixlore.dev>
References: <442987@nixpkgs.nixlore.dev> <442987.patch.1422ed88014e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442987#discussion_r2404112605
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -41,13 +41,16 @@ php.buildComposerProject2 (finalAttrs: {
> [...]
>    postInstall = ''
>      # Make available the console utility, as Kimai doesn't list this in
>      # composer.json.
>      mkdir -p "$out"/share/php/kimai "$out"/bin
>      ln -s "$out"/share/php/kimai/bin/console "$out"/bin/console
> +
> +    # Install bundled assets. This is normally done in `composer install`
> +    # post-install script but it's being skipped.

Very tiny punctuation nit & non-blocking but

> Install bundled assets. This is normally done in the `composer install` post-install script, but it’s being skipped.
