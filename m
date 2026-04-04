From: "Zirconium419122" <Zirconium419122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 8548 -> 8664
Date: Sat, 04 Apr 2026 17:54:12 +0000
Message-ID: <506681.rc3035859597@nixpkgs.nixlore.dev>
In-Reply-To: <506681.rc3035854451@nixpkgs.nixlore.dev>
References: <506681@nixpkgs.nixlore.dev> <506681.rc3035854451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506681#discussion_r3035859597
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -100,7 +100,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>    patches = [ ];
>  
>    postPatch = ''
> -    rm tools/server/public/index.html.gz
> +    shopt -s extglob
> +    rm tools/server/public/!(loading.html)

Removing all files beside `loading.html`, by using the `extglob` option in bash.
