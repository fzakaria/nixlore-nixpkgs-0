From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Mon, 27 Jul 2026 05:13:59 +0000
Message-ID: <546126.rc3654555837@nixpkgs.nixlore.dev>
In-Reply-To: <546126.rc3654382670@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.rc3654382670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3654555837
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
> +  # special handling for poppler versions, and the current upstream release also breaks it because

This is copying the style of the existing comments because Inkscape already has one patch to it to get it working with Poppler and I do not know if this incoming patchset, which breaks the current build, is indicative of a pattern of Inkscape not working with the latest Poppler versions or one-off
