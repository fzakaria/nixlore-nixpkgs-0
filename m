From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 11:32:35 +0000
Message-ID: <444470.rc2378783475@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.145d9726f37e@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.145d9726f37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2378783475
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -705,6 +705,12 @@ stdenvNoCC.mkDerivation {
>            include '-idirafter' ''${dir} >> $out/nix-support/libc-cflags
>          done
>        ''
> +      + optionalString (libc.w32api or null != null) ''
> +        echo '-idirafter ${lib.getDev libc.w32api}${
> +          libc.incdir or "/include/w32api"
> +        }' >> $out/nix-support/libc-cflags
> +        echo '-Wl,-L${lib.getLib libc.w32api}${libc.libdir or "/lib/w32api"}' >> $out/nix-support/libc-cflags

Shouldn't this one go in the linker wrapper?
