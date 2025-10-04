From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimai: fix bundled assets missing
Date: Sat, 04 Oct 2025 10:52:32 +0000
Message-ID: <442987.rc2403906248@nixpkgs.nixlore.dev>
In-Reply-To: <442987.patch.1422ed88014e@nixpkgs.nixlore.dev>
References: <442987@nixpkgs.nixlore.dev> <442987.patch.1422ed88014e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442987#discussion_r2403906248
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -41,13 +41,15 @@ php.buildComposerProject2 (finalAttrs: {
> [...]
>  
>    postInstall = ''
>      # Make available the console utility, as Kimai doesn't list this in
>      # composer.json.
>      mkdir -p "$out"/share/php/kimai "$out"/bin
>      ln -s "$out"/share/php/kimai/bin/console "$out"/bin/console
> +
> +    # Copy bundled assets into its place.

“into the store” might be better phrasing. The point is that the assets are missing from the Nix store & “its place” is a bit generic/unclear.
