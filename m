From: "neil-lobo" <neil-lobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatterino: fix audio for linux
Date: Thu, 04 Sep 2025 21:54:45 +0000
Message-ID: <440048.rc2323630462@nixpkgs.nixlore.dev>
In-Reply-To: <440048.rc2321240048@nixpkgs.nixlore.dev>
References: <440048@nixpkgs.nixlore.dev> <440048.rc2321240048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440048#discussion_r2323630462
X-GitHub-Login: neil-lobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatterino2/common.nix b/pkgs/by-name/ch/chatterino2/common.nix
> @@ -54,4 +55,11 @@ stdenv.mkDerivation {
> [...]
>    '';
> +
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    OLD_LIBS=`patchelf --print-rpath $out/bin/.chatterino-wrapped | tr ':' '\n'`
> +    NEW_LIBS=`echo -e "${lib.makeLibraryPath [ libpulseaudio ]}\n$OLD_LIBS" | uniq`
> +    RPATH=`echo "$NEW_LIBS" | tr '\n' ':'`
> +    patchelf --set-rpath $RPATH $out/bin/.chatterino-wrapped
> +  '';

Oh, cool! I didn't know `autoPatchelfHook` was a thing, this is a lot cleaner, thanks :)

do you know if this also does the equivalent on macos?
