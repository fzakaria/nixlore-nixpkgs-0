From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Thu, 23 Oct 2025 03:47:44 +0000
Message-ID: <454427.rc2453847162@nixpkgs.nixlore.dev>
In-Reply-To: <454427.rc2453835259@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev> <454427.rc2453835259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#discussion_r2453847162
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qxlsx/default.nix b/pkgs/development/libraries/qxlsx/default.nix
> @@ -17,6 +18,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-twOlAiLE0v7+9nWo/Gd+oiKT1umL3UnG1Xa0zDG7u7s=";
>    };
>  
> +  patches = [
> +    # Fix for Qt 6.10, can likely be removed when version bump passes v1.5.0.
> +    (fetchpatch {
> +      url = "https://github.com/QtExcel/QXlsx/commit/90d762625750c6b2c73f6cd96b633e9158aed72e.patch";

Interesting. Thank you for the review.

I have made the change, but no hash update was required, even when setting `hash=""` and rebuilding to get an updated hash.
