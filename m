From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Mon, 27 Jul 2026 01:14:37 +0000
Message-ID: <546126.rc3653892752@nixpkgs.nixlore.dev>
In-Reply-To: <546126.rc3653882537@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.rc3653882537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3653892752
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -62,7 +64,10 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "poppler-${suffix}";
> -  version = "26.06.0"; # beware: updates often break cups-filters build, check scribus too!
> +  # beware: updates often break cups-filters build, check scribus too! inkscape also seems to need

No, they're separate, but this comment only warned about those packages and it seems like Inkscape has a fair amount of patching to get it working with poppler which I ran into incidentally and so I thought this comment should be expanded to that since Inkscape's a rather important package to not break
