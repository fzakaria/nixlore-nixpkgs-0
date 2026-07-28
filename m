From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Tue, 28 Jul 2026 23:07:11 +0000
Message-ID: <546126.rc3669786918@nixpkgs.nixlore.dev>
In-Reply-To: <546126.patch.0d6d1e535f58@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.patch.0d6d1e535f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3669786918
X-GitHub-Login: booxter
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
> +      # packages catch and confusing results where test seem to pass in nixpkgs but not outside

Not sure I understand which "confusing results" you mean and which "test" seem to pass in nixpkgs but not outside of "them" (nixpkgs?)

Consider trimming it to minimum, e.g.

`poppler will skip gtk3 tests if it's not included in build closure, but some consumers still use gtk3`
