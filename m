From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to pkgs/by-name
Date: Mon, 26 Jan 2026 15:37:57 +0000
Message-ID: <483842.rc2728113230@nixpkgs.nixlore.dev>
In-Reply-To: <483842.rc2727758266@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev> <483842.rc2727758266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842#discussion_r2728113230
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualgl/package.nix b/pkgs/by-name/vi/virtualgl/package.nix
> @@ -2,7 +2,9 @@
>    stdenv,
>    lib,
>    virtualglLib,
> -  virtualglLib_i686 ? null,
> +  pkgsi686Linux,
> +  virtualglLib_i686 ?
> +    if stdenv.hostPlatform.system == "x86_64-linux" then pkgsi686Linux.virtualglLib else null,

This introduces a small regression (or just a change) when overriding: previously when this snippet was in all-packages.nix, it was possible to do `virtualgl.override { virtualglLib_i686 = /* some expression */; }`, but after inlining it in package.nix, it only works if the platform is x86_64-linux.
For `virtualgl` I think it's fine to inline it, as it seems unlikely that we want to use that package on other platforms.

I'm more curious about your opinion on using this pattern generally, for example to solve https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2455738507. This was also pointed in https://github.com/NixOS/nixpkgs/pull/474456#issuecomment-3734811572. I tried to give a better example in https://github.com/NixOS/nixpkgs/pull/474456#discussion_r2725951369.
