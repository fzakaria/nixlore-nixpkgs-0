From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.6.0_=E2=86=92_1.7.0?=
Date: Mon, 15 Jun 2026 17:52:25 +0000
Message-ID: <531970.rc3415470722@nixpkgs.nixlore.dev>
In-Reply-To: <531970.rc3414645064@nixpkgs.nixlore.dev>
References: <531970@nixpkgs.nixlore.dev> <531970.rc3414645064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531970#discussion_r3415470722
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -90,39 +93,57 @@ ocamlPackages.buildDunePackage (finalAttrs: {
> [...]
> -      ]
> -    }
> -
> -    runHook postInstall
> -  '';
> +  installPhase =
> +    let
> +      cmdliner = "${lib.getBin ocamlPackages.cmdliner}/bin/cmdliner";

Ah, I had no luck with it already being in the `buildInputs` but works in `nativeBuildInputs`.
