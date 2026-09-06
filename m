From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cascadia-code: use installFonts, add webfont output
Date: Sun, 06 Sep 2026 22:05:28 +0000
Message-ID: <560463.rc3945413563@nixpkgs.nixlore.dev>
In-Reply-To: <560463.rc3944656435@nixpkgs.nixlore.dev>
References: <560463@nixpkgs.nixlore.dev> <560463.rc3944656435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560463#discussion_r3945413563
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cascadia-code/package.nix b/pkgs/by-name/ca/cascadia-code/package.nix
> @@ -15,23 +16,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    runHook postInstall
> -  '';
> +  outputs = [
> +    "out"
> +    "webfont"
> +  ];
> +  rootDir = if useVariableFont then "ttf" else ".";
> +  excludeFonts = if useVariableFont then [ "static/*" ] else [ "ttf/*.ttf" ];

include/excludeFonts exists in #513516 which hasn't landed
