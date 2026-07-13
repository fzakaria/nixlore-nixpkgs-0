From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: fix build on Python 3.14
Date: Mon, 13 Jul 2026 18:33:20 +0000
Message-ID: <541487.rc3573189761@nixpkgs.nixlore.dev>
In-Reply-To: <541487.patch.ff3d8044cf03@nixpkgs.nixlore.dev>
References: <541487@nixpkgs.nixlore.dev> <541487.patch.ff3d8044cf03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541487#discussion_r3573189761
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cpplint/package.nix b/pkgs/by-name/cp/cpplint/package.nix
> @@ -17,6 +18,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      hash = "sha256-4crTuqynQt8Nyjqea6DpREtLy7ydRF0hNVnc7tUnO1k=";
>    };
>  
> +  # Fix Python 3.14 test failures. Remove with the next release.
> +  patches = [
> +    (fetchpatch2 {
> +      name = "drop-codecs-open.patch";
> +      url = "https://github.com/cpplint/cpplint/pull/405.patch?full_index=1";

Probably should be vendored: https://github.com/NixOS/nixpkgs/issues/476406#issuecomment-4605836518

Or at least fetched by commit hash, I guess
