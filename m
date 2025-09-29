From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] love: modernize build system and fix darwin runtime issues
Date: Mon, 29 Sep 2025 05:55:03 +0000
Message-ID: <446288.rc2386781236@nixpkgs.nixlore.dev>
In-Reply-To: <446288.patch.e0d9e2328c7f@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev> <446288.patch.e0d9e2328c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288#discussion_r2386781236
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/love/11.nix b/pkgs/development/interpreters/love/11.nix
> @@ -31,64 +30,110 @@ stdenv.mkDerivation rec {
> [...]
> +    runHook preInstall
> +    mkdir -p "$out/bin" "$out/lib"
> +    # binary
> +    install -m755 love "$out/bin/love"
> +    # shared lib: keep the exact filename the binary links against
> +    if [ -f libliblove.dylib ]; then
> +      install -m755 libliblove.dylib "$out/lib/"
> +    elif [ -f liblove.dylib ]; then

Are both cases actually possible? Feels like one is more or less «are we on macOS», and the other is noise.
