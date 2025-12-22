From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Mon, 22 Dec 2025 18:31:59 +0000
Message-ID: <473065.rc2640840546@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2639158686@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2639158686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2640840546
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blst/package.nix b/pkgs/by-name/bl/blst/package.nix
> @@ -44,17 +44,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      cat <<EOF > $out/lib/pkgconfig/libblst.pc
>      prefix=$out
> -    exec_prefix=''\\''${prefix}
> -    libdir=''\\''${exec_prefix}/lib
> -    includedir=''\\''${prefix}/include
> +    exec_prefix=''\${prefix}
> +    libdir=''\${exec_prefix}/lib
> +    includedir=''\${prefix}/include

I fixed, `exec_prefix`, `libdir`, and `includedir` definition, but I also change where they were used later in the file from:

```nix
   Cflags: -I''\\''${includedir}
   Libs: -L''\\''${libdir} -lblst

```

to:

```nix
    Cflags: -I \''${includedir}
    Libs: -L \''${libdir} -lblst
```
