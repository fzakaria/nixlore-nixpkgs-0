From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokefinder: 4.3.2 -> 4.4.2
Date: Sun, 29 Nov 2026 13:40:43 +0000
Message-ID: <590518.rc4731613306@nixpkgs.nixlore.dev>
In-Reply-To: <590518.rc4724186719@nixpkgs.nixlore.dev>
References: <590518@nixpkgs.nixlore.dev> <590518.rc4724186719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590518#discussion_r4731613306
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokefinder/package.nix b/pkgs/by-name/po/pokefinder/package.nix
> @@ -28,29 +39,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -        return cctx.compress(data)
> -
> -    def decompress(data):
> -        dctx = zstd.ZstdDecompressor()
> -        return dctx.decompress(data)
> -    EOF
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail 'set(CMAKE_OSX_ARCHITECTURES "x86_64;arm64")' ""

Done, thanks!
