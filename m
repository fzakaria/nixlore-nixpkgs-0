From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: add darwin support
Date: Thu, 22 Oct 2026 07:38:35 +0000
Message-ID: <577194.rc4345708321@nixpkgs.nixlore.dev>
In-Reply-To: <577194@nixpkgs.nixlore.dev>
References: <577194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577194#discussion_r4345708321
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
> @@ -93,6 +93,17 @@ stdenv.mkDerivation rec {
> [...]
> +    for cfg in $out/lib/fpc/etc/fpc.cfg $out/etc/fpc.cfg; do
> +      # Replace the Command Line Tools SDK path with the Nix SDK.
> +      # Remove the Command Line Tools binary search path (-FD) to use PATH.
> +      # Remove the Xcode binary search path (-FD) to use PATH.
> +      substituteInPlace "$cfg" \
> +        --replace-warn "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk" "$SDKROOT" \
> +        --replace-warn "-FD/Library/Developer/CommandLineTools/usr/bin" "" \
> +        --replace-warn "-FD/Applications/Xcode.app/Contents/Developer/usr/bin" ""

comments are annoying + why not replace fail
