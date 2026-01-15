From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Thu, 15 Jan 2026 19:41:05 +0000
Message-ID: <479767.rc2695712167@nixpkgs.nixlore.dev>
In-Reply-To: <479767.rc2695629545@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev> <479767.rc2695629545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767#discussion_r2695712167
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -62,7 +62,7 @@ jdk.overrideAttrs (oldAttrs: rec {
>      hash = "sha256-P2boCbGB66X8LB4sZHGFO8lqHbv6F4kqGVMGBd9yKu0=";
>    };
>  
> -  env = {
> +  env = (oldAttrs.env or { }) // {

Noted :) But I still like parens, since they remove all kinds of doubt about eval order for inexperienced nixers like me
