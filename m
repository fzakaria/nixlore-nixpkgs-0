From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: don't pull qtbase into cross-compiled builds
Date: Thu, 05 Feb 2026 00:40:55 +0000
Message-ID: <487060.rc2766548137@nixpkgs.nixlore.dev>
In-Reply-To: <487060.rc2766320791@nixpkgs.nixlore.dev>
References: <487060@nixpkgs.nixlore.dev> <487060.rc2766320791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487060#discussion_r2766548137
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v4/v4l-utils/package.nix b/pkgs/by-name/v4/v4l-utils/package.nix
> @@ -30,7 +30,7 @@
>  
>  let
>    withQt = withUtils && withGUI;
> -
> +  isCrossBuild = stdenv.buildPlatform != stdenv.hostPlatform;

I was also thinking about adding something just like that :)
