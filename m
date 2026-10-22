From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Thu, 22 Oct 2026 12:20:08 +0000
Message-ID: <577231.rc4348219477@nixpkgs.nixlore.dev>
In-Reply-To: <577231.rc4346140436@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.rc4346140436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4348219477
X-GitHub-Login: 7c6f434c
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

If it is LLM-assisted, then the commit messages need disclosure according to the automation policy.
