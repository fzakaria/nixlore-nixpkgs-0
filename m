From: "adryd325" <adryd325@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: Fix crash when dragging items in the layers menu
Date: Thu, 03 Dec 2026 14:25:21 +0000
Message-ID: <594368.rc4786137022@nixpkgs.nixlore.dev>
In-Reply-To: <594368.rc4778710127@nixpkgs.nixlore.dev>
References: <594368@nixpkgs.nixlore.dev> <594368.rc4778710127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594368#discussion_r4786137022
X-GitHub-Login: adryd325
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -113,6 +113,16 @@ stdenv.mkDerivation (finalAttrs: {
>      ./fix-build-poppler-26.06.0.patch
>      # https://gitlab.com/inkscape/inkscape/-/merge_requests/8034
>      ./fix-build-poppler-26.07.0.patch
> +    # https://gitlab.com/inkscape/inkscape/-/merge_requests/7996
> +    (fetchpatch {
> +      name = "fix-drag-crash3";
> +      url = "https://gitlab.com/inkscape/inkscape/-/merge_requests/7996.patch";

implementing this. since one commit is just fixing CI (and thats the one i was using excludes for) i simply won't apply that one
