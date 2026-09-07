From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zvbi: fix build with `pkgsLLVM`
Date: Mon, 07 Sep 2026 23:28:01 +0000
Message-ID: <552707.rc3953119834@nixpkgs.nixlore.dev>
In-Reply-To: <552707.patch.e7f08dd485ec@nixpkgs.nixlore.dev>
References: <552707@nixpkgs.nixlore.dev> <552707.patch.e7f08dd485ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552707#discussion_r3953119834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
> @@ -37,6 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
>      libintl
>    ];
>  
> +  env = lib.optionalAttrs (stdenv.hostPlatform.isLinux && stdenv.cc.isClang) {

```suggestion
  env = {
```
I think this is better to easier notice when it no longer applies
