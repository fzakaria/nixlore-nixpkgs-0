From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flann, dartsim: fix build on darwin
Date: Mon, 17 Nov 2025 06:09:39 +0000
Message-ID: <462439.rc2532827495@nixpkgs.nixlore.dev>
In-Reply-To: <462439.patch.50d3018696de@nixpkgs.nixlore.dev>
References: <462439@nixpkgs.nixlore.dev> <462439.patch.50d3018696de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462439#discussion_r2532827495
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
> @@ -138,6 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
>      python3Packages.pythonImportsCheckHook
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-literal-operator";

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=deprecated-literal-operator";
```
