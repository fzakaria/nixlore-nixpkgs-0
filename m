From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] avogadro2: 1.102.1 -> 1.103.0
Date: Wed, 18 Feb 2026 12:43:43 +0000
Message-ID: <491734.rc2822147718@nixpkgs.nixlore.dev>
In-Reply-To: <491734.rc2821894021@nixpkgs.nixlore.dev>
References: <491734@nixpkgs.nixlore.dev> <491734.rc2821894021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491734#discussion_r2822147718
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2693,7 +2693,7 @@ with pkgs;
>  
>    jl = haskellPackages.jl;
>  
> -  jkqtplotter = libsForQt5.callPackage ../development/libraries/jkqtplotter { };
> +  jkqtplotter = callPackage ../development/libraries/jkqtplotter { };

Ah ok, then the section below resolves the question.
If Avogadro2 only builds with Qt6, then your version is correct.


```
Packages supporting multiple Qt versions 
If your package is a library that can be built with multiple Qt versions, you may want to take Qt modules as separate arguments (qtbase, qtdeclarative etc.), and invoke the package from pkgs/top-level/qt5-packages.nix or pkgs/top-level/qt6-packages.nix using the respective callPackage functions.

Applications should generally be built with upstream’s preferred Qt version.
```
