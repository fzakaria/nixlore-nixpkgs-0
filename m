From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimai: fix bundled assets missing
Date: Sat, 04 Oct 2025 16:10:39 +0000
Message-ID: <442987.rc2404071751@nixpkgs.nixlore.dev>
In-Reply-To: <442987.rc2403906248@nixpkgs.nixlore.dev>
References: <442987@nixpkgs.nixlore.dev> <442987.rc2403906248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442987#discussion_r2404071751
X-GitHub-Login: peat-psuwit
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

Hmm... I mean I'm not trying to say they're not in Nix store/derivative (although they really aren't), rather that it's not installed... Now that I think about it, something like:

```suggestion
    # Install bundled assets. This is ordinarily done as `composer install`
    # post-install script but is being skipped.
```

probably work better. What do you think?
