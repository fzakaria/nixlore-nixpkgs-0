From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ogre-next: add darwin support
Date: Tue, 07 Apr 2026 10:00:01 +0000
Message-ID: <501202.rc3044247905@nixpkgs.nixlore.dev>
In-Reply-To: <501202.rc2962825789@nixpkgs.nixlore.dev>
References: <501202@nixpkgs.nixlore.dev> <501202.rc2962825789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501202#discussion_r3044247905
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/og/ogre-next/package.nix b/pkgs/by-name/og/ogre-next/package.nix
> @@ -41,6 +43,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      --replace-fail \
> +        'set(OGRE_OSX_BUILD_CONFIGURATION "$(PLATFORM_NAME)/$(CONFIGURATION)")' \
> +        'if (OGRE_BUILD_LIBS_AS_FRAMEWORKS)
> +    set(OGRE_OSX_BUILD_CONFIGURATION "$(PLATFORM_NAME)/$(CONFIGURATION)")' \
> +      --replace-fail \
> +        'ogre_config_framework(''${OGRE_NEXT}Main)' \
> +        'endif ()
> +    ogre_config_framework(''${OGRE_NEXT}Main)'

Good point, postPatch has been simplified. I hadn't intended to upstream this patch.
