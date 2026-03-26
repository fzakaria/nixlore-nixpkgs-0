From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Thu, 26 Mar 2026 05:30:35 +0000
Message-ID: <500850.rc2992583582@nixpkgs.nixlore.dev>
In-Reply-To: <500850.rc2989932311@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev> <500850.rc2989932311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#discussion_r2992583582
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -164,28 +184,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # basename libiconv.2.dylib into a single bundled file. libintl is linked
> +    # against Darwin libiconv's ABI (_iconv), while libpsl pulls GNU libiconv
> +    # (_libiconv) into the closure. Point libintl back at the Darwin store path
> +    # to avoid the basename collision inside the app bundle.
> +    install_name_tool \
> +      -change @rpath/libiconv.2.dylib ${libiconv}/lib/libiconv.2.dylib \
> +      $out/Applications/Transmission.app/Contents/MacOS/libintl.8.dylib
>    '';

I tried...
Transmission runs the dylib copying 3 times, overwriting iconv with 2 different versions 5 times on each run. After removing more and more weirdness from cmake I end up with a few `chmod: cannot access '': No such file or directory` from the install step and `chmod: changing permissions of '/nix/store/86yrnv1nriqsny05w02q3n0g4j2avrn8-transmission-4.1.1/Applications/Transmission.app/Contents/MacOS/libz.dylib': Operation not permitted` from the fixup.

Sorry, this is not a hole I want to dig :( I'd have to start ripping out lots of the original cmake at that point.
