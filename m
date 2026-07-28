From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Tue, 28 Jul 2026 22:52:30 +0000
Message-ID: <546126.rc3669724175@nixpkgs.nixlore.dev>
In-Reply-To: <546126.rc3654382670@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.rc3654382670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3669724175
X-GitHub-Login: booxter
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
> +  # special handling for poppler versions, and the current upstream release also breaks it because

(Opinion) If the concern is only about build failures, and we already collect everything relevant in `passthru.tests`, it's not clear what the value the current (or edited) comment here delivers: contributors and committers (are supposed to) run those when they touch the package. Personally, I'd just remove the comment.
