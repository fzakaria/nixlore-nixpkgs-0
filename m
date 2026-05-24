From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Sun, 24 May 2026 21:51:15 +0000
Message-ID: <522847.rc3295359345@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3293954155@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3293954155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3295359345
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -375,6 +377,10 @@ pipe
>  
>          NIX_LDFLAGS = optionalString hostPlatform.isSunOS "-lm";
>  
> +        NIX_CFLAGS_COMPILE = optionalString (
> +          hostPlatform.isDarwin && langAda
> +        ) "-isysroot ${apple-sdk_15.sdkroot}";

I think the issue is not specific to AlireGNAT. There are newer GCC 14 aarch64-darwin patches that fix `__FLT_EVAL_METHOD__` handling, but they don’t fully cover the remaining edge cases when compiling GNAT against the Apple SDK 14 headers, especially around floating-point related header behavior. So gating this on `stdenv.cc.cc.isAlireGNAT` would likely be too narrow, since the same issues appear to affect other toolchains rather than just the AlireGNAT setup.
