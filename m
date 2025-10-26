From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Sun, 26 Oct 2025 21:53:45 +0000
Message-ID: <454427.rc2464127678@nixpkgs.nixlore.dev>
In-Reply-To: <454427.rc2453835259@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev> <454427.rc2453835259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#discussion_r2464127678
X-GitHub-Login: bjornfor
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

I had to look it up -- it's `filterdiff` from patchutils that filters/normalizes/removes metadata from the patch before it gets hashed. So the `full_index=1` will have no effect on fetchpatch, AFAICT. (fetchpatch2 on the other hand benefits from `full_index=1`.)
