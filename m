From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery{,_2}: use buildGo127Module
Date: Fri, 25 Sep 2026 09:53:43 +0000
Message-ID: <565040.rc4103336573@nixpkgs.nixlore.dev>
In-Reply-To: <565040.patch.75040c69546d@nixpkgs.nixlore.dev>
References: <565040@nixpkgs.nixlore.dev> <565040.patch.75040c69546d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565040#discussion_r4103336573
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-mockery_2/package.nix b/pkgs/by-name/go/go-mockery_2/package.nix
> @@ -1,14 +1,17 @@
> [...]
>    gotestsum,
> -  getent,
> +  lib,
> +  versionCheckHook,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGo127Module (finalAttrs: {

Why does the old go-mockery_2 that's unchanged need a new copy of go?

It's own direct requirement is still 1.25.0 minimum. Is there a dependency that forces 1.27+?
