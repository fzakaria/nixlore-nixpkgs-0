From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Wed, 27 May 2026 16:55:06 +0000
Message-ID: <522847.rc3312430308@nixpkgs.nixlore.dev>
In-Reply-To: <522847.rc3308218489@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.rc3308218489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3312430308
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -159,26 +162,25 @@ let
> [...]
>        # and many modern features get disabled (libssp is used instead of
>        # target-specific implementations and similar). More details at:
>        #   https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186822355
>        #
> -      # We pick "/" path to effectively avoid sysroot offset and make it work
> -      # as a native case.
> -      # Darwin requires using the SDK as the sysroot for `SDKROOT` to work correctly.
> -      "--with-build-sysroot=${if targetPlatform.isDarwin then apple-sdk.sdkroot else "/"}"

Hi, this was a mistake on my side. I had assumed --with-build-sysroot was handled in the cross-compilation flags list, but that is not the case. I’ve restored it to preserve cross-compilation compatibility.
