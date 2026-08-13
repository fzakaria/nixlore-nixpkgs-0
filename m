From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Thu, 13 Aug 2026 12:29:02 +0000
Message-ID: <428871.rc3775312989@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc3774291659@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc3774291659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r3775312989
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -105,7 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # Non-typical naming confuses libtool which then refuses to use zlib's DLL
>      # in some cases, e.g. when compiling libpng.
>      + lib.optionalString (stdenv.hostPlatform.isMinGW && shared) ''
> -      ln -s zlib1.dll $out/bin/libz.dll
> +      mkdir -p $out/bin
> +      mv $out/lib/*.dll* $out/bin

On Windows DLL files need to be discoverable on $PATH for an executable to load them. It is customary in Windows to streamline this by just lumping DLL files into the same directory with their executable unless it is a system library in which case it lives - I believe - under `C:\Windows`. Windows defaults the search path to include the directory alongside the binary and that one system path.

The other solution would be wrapping Windows binaries to point them to the paths, but knowing the paths ahead of time would be nigh impossible for us since binaries wouldn't be running out of the Nix store there.
