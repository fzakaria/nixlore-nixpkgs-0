From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] textadept: change qt5 to qt6
Date: Wed, 12 Aug 2026 17:30:47 +0000
Message-ID: <551954.rc3768767387@nixpkgs.nixlore.dev>
In-Reply-To: <551954.patch.ad05f7b50bfc@nixpkgs.nixlore.dev>
References: <551954@nixpkgs.nixlore.dev> <551954.patch.ad05f7b50bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551954#discussion_r3768767387
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textadept/package.nix b/pkgs/by-name/te/textadept/package.nix
> @@ -20,9 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-vpBmDcnaHdpYZIfcy482G4NGor+64Dh1tzryb8JJ+c8=";
>    };
>  
> -  nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ libsForQt5.wrapQtAppsHook ];
> +  nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ qt6.wrapQtAppsHook  qt6.qt5compat ];
>  
> -  buildInputs = lib.optionals withQt [ libsForQt5.qtbase ] ++ lib.optionals withCurses ncurses;
> +  buildInputs = lib.optionals withQt [ qt6Packages.qtbase ] ++ lib.optionals withCurses ncurses;

```suggestion
  buildInputs = lib.optionals withQt [ qt6.qtbase ] ++ lib.optionals withCurses ncurses;
```
