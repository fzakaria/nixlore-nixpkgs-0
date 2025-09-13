From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Sat, 13 Sep 2025 12:14:02 +0000
Message-ID: <439314.rc2346510081@nixpkgs.nixlore.dev>
In-Reply-To: <439314.patch.ccc56d1a79ff@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev> <439314.patch.ccc56d1a79ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#discussion_r2346510081
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -425,6 +425,11 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
>                #   ...-binutils-patchelfed-ld-2.40/bin/ld: ...-xgcc-13.0.0/libexec/gcc/x86_64-unknown-linux-gnu/13.0.1/liblto_plugin.so:
>                #     error loading plugin: ...-bootstrap-tools/lib/libpthread.so.0: undefined symbol: __libc_vfork, version GLIBC_PRIVATE
>                enableLTO = false;
> +
> +              # relocatable libs may not be available in the bootstrap
> +              # which will cause compilation to fail with
> +              # configure: error: C compiler cannot create executables

As the bootstrap tools are updated, will this change?  If so, can we be more specific about how to tell when we no longer need to do this?
