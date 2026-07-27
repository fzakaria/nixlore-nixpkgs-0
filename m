From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Mon, 27 Jul 2026 07:31:44 +0000
Message-ID: <546126.rc3655197158@nixpkgs.nixlore.dev>
In-Reply-To: <546126.rc3654382670@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.rc3654382670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3655197158
X-GitHub-Login: jtojnar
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

Actually, we started adding them to passthru.tests so maybe just make this comment refer to that.
