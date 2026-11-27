From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokefinder: 4.3.2 -> 4.4.2
Date: Fri, 27 Nov 2026 22:45:01 +0000
Message-ID: <590518.rc4724186719@nixpkgs.nixlore.dev>
In-Reply-To: <590518.patch.2650471b863c@nixpkgs.nixlore.dev>
References: <590518@nixpkgs.nixlore.dev> <590518.patch.2650471b863c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590518#discussion_r4724186719
X-GitHub-Login: leo60228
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

Would `cmakeFlags = [ (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch) ];` (as done for several other packages) not be preferable to minimize patching?
