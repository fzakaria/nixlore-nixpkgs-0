From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] part-db: 1.14.5 -> 2.4.0
Date: Sun, 18 Jan 2026 19:25:00 +0000
Message-ID: <478418.rc2702662376@nixpkgs.nixlore.dev>
In-Reply-To: <478418.patch.67a0eb79fa73@nixpkgs.nixlore.dev>
References: <478418@nixpkgs.nixlore.dev> <478418.patch.67a0eb79fa73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478418#discussion_r2702662376
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/part-db/package.nix b/pkgs/by-name/pa/part-db/package.nix
> @@ -40,15 +36,25 @@ let
> [...]
> +    composerStrictValidation = false;
>      composerNoPlugins = false;
>  
>      postInstall = ''
> +      chmod -R u+w $out/share
> +      cd "$out"/share/php/part-db
> +      echo "Running composer dump-autoload to generate autoload_runtime.php..."
> +      composer dump-autoload --no-interaction

I don't think this part is needed with `buildComposerProject2`.
