From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Thu, 28 May 2026 02:35:20 +0000
Message-ID: <522847.rc3315006996@nixpkgs.nixlore.dev>
In-Reply-To: <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3315006996
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -53,6 +55,8 @@ let
>      targetPlatform
>      ;
>  
> +  appleSdk = if langAda && !is13 then apple-sdk_15 else apple-sdk_14;

Is the 14.4 SDK a requirement, or can it use the 15.6 SDK? When the minimum version is bumped to 15.0 for 26.11, the 15.6 SDK will be made the default, and the 14.4 SDK will be dropped. This doesn’t have to be changed now, but it would be good to know when that happens if there’s any anticipated breakage.
