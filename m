From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] manifold: 3.1.1 -> 3.2.0
Date: Thu, 17 Jul 2025 18:18:26 +0000
Message-ID: <425590.rc2213998695@nixpkgs.nixlore.dev>
In-Reply-To: <425590.rc2209332935@nixpkgs.nixlore.dev>
References: <425590@nixpkgs.nixlore.dev> <425590.rc2209332935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425590#discussion_r2213998695
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
> @@ -41,14 +42,25 @@ stdenv.mkDerivation (finalAttrs: {
>      test/manifold_test --gtest_filter=-CrossSection.RoundOffset
>    '';
>  
> +  passthru = {
> +    tbb = tbb_2021;
> +    tests = {

the `tests` passthru is by default built by ofborg, meaning a bump to `manifold` would also build `manifold3d` which is nice to have in case no one thinks of running nixpkgs-review
