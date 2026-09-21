From: "tejaslodayadd" <tejaslodayadd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery{,_2}: use buildGo127Module
Date: Mon, 21 Sep 2026 20:55:19 +0000
Message-ID: <565040.rc4066341762@nixpkgs.nixlore.dev>
In-Reply-To: <565040.patch.75040c69546d@nixpkgs.nixlore.dev>
References: <565040@nixpkgs.nixlore.dev> <565040.patch.75040c69546d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565040#discussion_r4066341762
X-GitHub-Login: tejaslodayadd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
> @@ -1,14 +1,18 @@
>  {
> -  lib,
> -  stdenv,
> -  buildGoModule,
> +  # mockery has historically required dependency (and sometimes source) changes
> +  # to support new versions of go so always use the latest specific go version
> +  # that mockery supports rather than buildGoLatestModule.
> +  # This can be bumped when a mockery release details support for a new version of go.

unnecessary verbose comments
