From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Thu, 15 Jan 2026 19:33:48 +0000
Message-ID: <479767.rc2695691572@nixpkgs.nixlore.dev>
In-Reply-To: <479767.rc2694667305@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev> <479767.rc2694667305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767#discussion_r2695691572
X-GitHub-Login: jys1670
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

Yeah, I know 17 is scheduled for removal, but it's better to fix the cursor issues here anyway. Someone might still use 17 locally after removal for specific needs, so let's remove it at a state where it's fully working.
