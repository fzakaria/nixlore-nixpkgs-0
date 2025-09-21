From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: don't define metal test for linux
Date: Sun, 21 Sep 2025 21:21:37 +0000
Message-ID: <445066.rc2366398830@nixpkgs.nixlore.dev>
In-Reply-To: <445066.rc2366395886@nixpkgs.nixlore.dev>
References: <445066@nixpkgs.nixlore.dev> <445066.rc2366395886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445066#discussion_r2366398830
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -177,7 +177,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>    doCheck = false;
>  
>    passthru = {
> -    tests = {
> +    tests = lib.optionalAttrs stdenv.buildPlatform.isDarwin {

I am not sure why I put build here, sorry.
