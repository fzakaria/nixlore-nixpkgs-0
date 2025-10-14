From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 14 Oct 2025 11:16:09 +0000
Message-ID: <445672.rc2428781801@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2428538189@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2428538189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2428781801
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -67,7 +134,7 @@ in
>    buildFlags ? [ ],
>    haddockFlags ? [ ],
>    description ? null,
> -  doCheck ? !isCross,
> +  doCheck ? isCross -> crossSupport.canCheck pname,

https://github.com/NixOS/nixpkgs/pull/451928
