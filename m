From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Thu, 15 Jan 2026 14:43:44 +0000
Message-ID: <479767.rc2694667305@nixpkgs.nixlore.dev>
In-Reply-To: <479767.patch.cfd5a5e7e8a2@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev> <479767.patch.cfd5a5e7e8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767#discussion_r2694667305
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix
> @@ -60,7 +60,7 @@ openjdk17.overrideAttrs (oldAttrs: rec {
>      hash = "sha256-Ckv2SNugHK75Af+ZzI91+QodOHIa5TMcjVQYsO45mQo=";
>    };
>  
> -  env = {
> +  env = (oldAttrs.env or { }) // {

17 is not used anymore but I think this is okay.
