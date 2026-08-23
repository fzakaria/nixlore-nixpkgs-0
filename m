From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textadept: update qt5 -> qt6
Date: Sun, 23 Aug 2026 16:14:23 +0000
Message-ID: <555186.rc3838975956@nixpkgs.nixlore.dev>
In-Reply-To: <555186.patch.cf8c31922556@nixpkgs.nixlore.dev>
References: <555186@nixpkgs.nixlore.dev> <555186.patch.cf8c31922556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555186#discussion_r3838975956
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textadept/package.nix b/pkgs/by-name/te/textadept/package.nix
> @@ -20,9 +20,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ libsForQt5.wrapQtAppsHook ];
> +  nativeBuildInputs = [
> +    cmake
> +  ]
> +  ++ lib.optionals withQt [
> +    qt6.wrapQtAppsHook
> +    qt6.qt5compat

I'm fairly sure `qt6.qt5compat` needs to go in buildInputs, not nativeBuildInputs. It's a compat library needed by the target and not just during build, so the current setup probably breaks if you try to cross-compile.

If you search for that in the rest of nixpkgs it's always in buildInputs AFAICT.
