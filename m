From: "mosra" <mosra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Sun, 08 Nov 2026 15:55:11 +0000
Message-ID: <583190.rc4506820413@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4502378769@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4502378769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4506820413
X-GitHub-Login: mosra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magnum-plugins/package.nix b/pkgs/by-name/ma/magnum-plugins/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    (lib.cmakeBool "MAGNUM_WITH_PNGIMPORTER" withPngImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_PRIMITIVEIMPORTER" withPrimitiveImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_STANFORDIMPORTER" withStanfordImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_STBIMAGECONVERTER" withStbImageConverter)
> +    (lib.cmakeBool "MAGNUM_WITH_STBIMAGEIMPORTER" withStbImageImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_STBTRUETYPEFONT" withStbTrueTypeFont)
> +    (lib.cmakeBool "MAGNUM_WITH_STBVORBISAUDIOIMPORTER" withStbVorbisAudioImporter)
> +    (lib.cmakeBool "MAGNUM_WITH_UVIMAGECONVERTER" withUvImageConverter)

I'd say all dependency-less plugins / libraries / tools make sense to enable by default, I pay attention to compile times so those shouldn't cause headaches. (The tests on the other hand *do* take a lot of time to build and run because there's simply too many of them, so maybe have them off by default, or have a possibility to disable not just running but also building of them.)

For plugins that need external dependencies I suppose it'd be about implicitly enabling only those where the dependency isn't too heavy. Which is usually the case for, say, `libpng` or `libjpeg` but -- depending on how nix packages them -- might not be for `webp`, `harfbuzz`, `glslang` or `libavif`. 

Maybe just be conservative at first, enable only the very essentials, and enable more if it eventually makes sense or if people complain? Or just mirror what I do for other packages elsewhere, such as here for Homebrew: https://github.com/mosra/magnum-plugins/blob/master/package/homebrew/magnum-plugins.rb (Other repos have Homebrew packages in similar locations if you want to check.)

> we should only be missing the `devil` plugin as `devil` isn't packaged here yet.

DevIL is a rather ancient library and isn't very useful nowadays anymore. I didn't deprecate that plugin yet because certain strange formats have no other importer but I don't think it's too important to have it.
