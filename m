From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.8.5 -> 2.8.11, add completion, adopt
Date: Sun, 24 Aug 2025 10:38:23 +0000
Message-ID: <435943.rc2296607334@nixpkgs.nixlore.dev>
In-Reply-To: <435943.rc2294788108@nixpkgs.nixlore.dev>
References: <435943@nixpkgs.nixlore.dev> <435943.rc2294788108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435943#discussion_r2296607334
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/pkgs/composer-phar.nix b/pkgs/build-support/php/pkgs/composer-phar.nix
> @@ -46,13 +50,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    meta = {
>      changelog = "https://github.com/composer/composer/releases/tag/${finalAttrs.version}";
>      description = "Dependency Manager for PHP, shipped from the PHAR file";
>      homepage = "https://getcomposer.org/";
>      license = lib.licenses.mit;
>      mainProgram = "composer";
> -    maintainers = with lib.maintainers; [ ];
> +    maintainers = lib.teams.php.members ++ [ lib.maintainers.patka ];

It does, I'm personally just not much of a fan of having these two fields for practically the same. Changed it regardless.
