From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Wed, 25 Mar 2026 20:30:37 +0000
Message-ID: <500850.rc2990874646@nixpkgs.nixlore.dev>
In-Reply-To: <500850.rc2989932311@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev> <500850.rc2989932311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#discussion_r2990874646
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

Unfortunately not, without the fixup I get this issue https://github.com/NixOS/nixpkgs/pull/500850#issuecomment-4078394112
I spent a lot of time trying to get it working, but no luck 😔 If you have some ideas for a different approach, I'm happy to try though!
