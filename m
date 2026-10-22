From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Thu, 22 Oct 2026 12:53:44 +0000
Message-ID: <577231.rc4348542415@nixpkgs.nixlore.dev>
In-Reply-To: <577231.rc4346140436@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.rc4346140436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4348542415
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
> @@ -93,6 +93,17 @@ stdenv.mkDerivation rec {
> [...]
> +      # Replace the Command Line Tools SDK path with the Nix SDK.
> +      # Remove the Command Line Tools binary search path (-FD) to use PATH.
> +      # Remove the Xcode binary search path (-FD) to use PATH.
> +      substituteInPlace "$cfg" \
> +        --replace-fail "/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk" "$SDKROOT" \
> +        --replace-fail "-FD/Library/Developer/CommandLineTools/usr/bin" "" \
> +        --replace-fail "-FD/Applications/Xcode.app/Contents/Developer/usr/bin" ""
> +    done

Done. Added `Co-authored-by` and `Assisted-by:` fields to commit message.
