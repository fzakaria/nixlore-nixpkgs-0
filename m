From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Thu, 28 May 2026 02:51:24 +0000
Message-ID: <522847.rc3315078782@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3315006996@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3315006996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3315078782
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -53,6 +55,8 @@ let
>      targetPlatform
>      ;
>  
> +  appleSdk = if langAda && !is13 then apple-sdk_15 else apple-sdk_14;

Not a requirement, it will build with apple-sdk_15 as well. I opted for the older SDK here to avoid potential compatibility issues on older Darwin platforms.
