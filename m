From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: don't define metal test for linux
Date: Sun, 21 Sep 2025 21:12:19 +0000
Message-ID: <445066.rc2366395886@nixpkgs.nixlore.dev>
In-Reply-To: <445066.patch.b5f92b238522@nixpkgs.nixlore.dev>
References: <445066@nixpkgs.nixlore.dev> <445066.patch.b5f92b238522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445066#discussion_r2366395886
X-GitHub-Login: LunNova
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

nit: is buildPlatform right? i feel like if we ever got the ability to cross build from linux -> darwin this check would be doing the wrong thing. probably doesn't matter since we can't do that.
