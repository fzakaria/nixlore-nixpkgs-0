From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cross-compilation support for SuperH (sh4)
Date: Wed, 15 Apr 2026 16:55:47 +0000
Message-ID: <510065.rc3088068095@nixpkgs.nixlore.dev>
In-Reply-To: <510065.rc3087723118@nixpkgs.nixlore.dev>
References: <510065@nixpkgs.nixlore.dev> <510065.rc3087723118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510065#discussion_r3088068095
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
> @@ -103,7 +103,17 @@ lib.pipe drv
>                  # strip runs over libgcc_s.so and remove debug references to headers:
>                  #   https://github.com/NixOS/nixpkgs/issues/316114
>                  + lib.optionalString enableLibGccOutput (
> +                  # SH installs libgcc into a multilib subdirectory (e.g. lib/!m4/)
> +                  # even with --disable-multilib; move files to the expected location.

Tracked in GCC as bug [#121998](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=121998), `--disable-multilib` does not suppress multilib OS directory names when `MULTILIB_OSDIRNAMES` is set in the target config. GCC maintainer (Andrew Pinski) considers this by design. I think many distros work around this with a similar patch to ours: [OpenEmbedded](https://git.openembedded.org/openembedded-core/tree/meta/recipes-devtools/gcc/gcc-5.4/0031-Disable-the-MULTILIB_OSDIRNAMES-and-other-multilib-o.patch?h=morty), [Buildroot](https://git.busybox.net/buildroot/commit/?id=19d5953bf15b9e68d083fc72bcd40b02b7ab810a), [Gentoo](https://bugs.gentoo.org/675954).
