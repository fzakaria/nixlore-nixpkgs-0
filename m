From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Mon, 27 Jul 2026 10:37:33 +0000
Message-ID: <546126.rc3656360427@nixpkgs.nixlore.dev>
In-Reply-To: <546126.rc3653879207@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.rc3653879207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3656360427
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -187,6 +205,15 @@ stdenv.mkDerivation (finalAttrs: {
>        pkg-config = testers.hasPkgConfigModules {
>          package = finalAttrs.finalPackage;
>        };
> +    }
> +    // lib.optionalAttrs (!minimal) {
> +      # Poppler will skip tests if GTK3 is not detected, but this masks issues that downstream

poppler and popplerůglib has some tests that use GTK 3. But we do not want to pull gtk3 into the build closure since we are trying to get rid of GTK 3 in favour of GTK 4.
