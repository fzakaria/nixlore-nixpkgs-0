From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Sun, 08 Nov 2026 14:57:23 +0000
Message-ID: <583190.rc4506640750@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4502378769@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4502378769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4506640750
X-GitHub-Login: arntanguy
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

Done in [b9bcc92](https://github.com/NixOS/nixpkgs/pull/583190/commits/b9bcc9266e0ee3abaaeba33bcbc946267c85ed2f)

Do you have a recommendation on what would make most sense as a default set of enabled plugins/integrations/extras? The default set will be built by `nixpkgs`'s CI and available in the official binary cache, while any other combination will need to be built by the users (the nix derivations in this PR define how to build them in a reproducible way along with which dependencies to install, but they'll still need to spend the CPU time to build them).

If i did not forget any, we should only be missing the `devil` plugin as `devil` isn't packaged here yet. I'll see if I find the time/will to add it.
