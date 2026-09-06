From: "ryanccn" <ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cascadia-code: use installFonts, add webfont output
Date: Sun, 06 Sep 2026 17:06:17 +0000
Message-ID: <560463.rc3944656435@nixpkgs.nixlore.dev>
In-Reply-To: <560463.patch.404290c92a9d@nixpkgs.nixlore.dev>
References: <560463@nixpkgs.nixlore.dev> <560463.patch.404290c92a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560463#discussion_r3944656435
X-GitHub-Login: ryanccn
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

I'm afraid Gemini is terribly misguided and you apparently have not fully tested the changes that you've made. These options do not exist and therefore `useVariableFont` has no effect on the built package whatsoever.
