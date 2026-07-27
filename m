From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Mon, 27 Jul 2026 01:13:29 +0000
Message-ID: <546126.rc3653890371@nixpkgs.nixlore.dev>
In-Reply-To: <546126.rc3653859099@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.rc3653859099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3653890371
X-GitHub-Login: ETCaton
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

It surfaces the same error through poppler's test suite that mat2 bumbles into so I thought it sensible to group them personally
