From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Mon, 16 Nov 2026 09:36:52 +0000
Message-ID: <583190.rc4584049240@nixpkgs.nixlore.dev>
In-Reply-To: <583190.rc4502378769@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.rc4502378769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4584049240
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

@mosra done in [f7fc918](https://github.com/NixOS/nixpkgs/pull/583190/commits/f7fc918b7602c4f608042598b388e18f74da041c)

I have the following remaining unit tests failures:

PlutoSvgImporterTest fails with:
```
magnum-plugins> 15/34 Test #22: PlutoSvgImporterTest ..............***Failed    0.01 sec
magnum-plugins> Starting Magnum::Trade::Test::PlutoSvgImporterTest with 13 test cases...
magnum-plugins>     OK [01] invalid()
magnum-plugins>   FAIL [02] load(*.svg) at /build/source/src/MagnumPlugins/PlutoSvgImporter/Test/PlutoSvgImporterTest.cpp:176
magnum-plugins>         Images *image and Utility::Path::join(RESVGIMPORTER_TEST_DIR, data.expected) have mean delta above threshold, actual 0.155599 but at most 0.138 expected. Max delta 8.75 is within threshold 8.75. Delta image:
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                    NN~==:MN    |
magnum-plugins>           |                    =,,,,,,:    |
magnum-plugins>           |                    =,,,,,,~    |
magnum-plugins>           |                    MN,:::,     |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>         Top 10 out of 60 pixels above max/mean threshold:
magnum-plugins>           [26,11] #2e8bd00b, expected #3080bf10 (Δ = 8.75)
magnum-plugins>           [20,5] #2e8bd00b, expected #3080bf10 (Δ = 8.75)
magnum-plugins>           [21,11] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [27,10] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [20,10] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [21,4] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [24,11] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>           [23,11] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>           [20,8] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>           [20,7] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>   FAIL [03] load(*.svg, 48 DPI) at /build/source/src/MagnumPlugins/PlutoSvgImporter/Test/PlutoSvgImporterTest.cpp:176
magnum-plugins>         Images *image and Utility::Path::join(RESVGIMPORTER_TEST_DIR, data.expected) have mean delta above threshold, actual 0.13151 but at most 0.127 expected. Max delta 3.75 is within threshold 3.75. Delta image:
magnum-plugins>           |                |
magnum-plugins>           |                |
magnum-plugins>           |                |
magnum-plugins>           |          Z=Z=  |
magnum-plugins>           |          M==M  |
magnum-plugins>           |                |
magnum-plugins>         Top 10 out of 16 pixels above max/mean threshold:
magnum-plugins>           [13,2] #337fcc1e, expected #2c84ca1d (Δ = 3.75)
magnum-plugins>           [10,2] #337fcc1e, expected #2c84ca1d (Δ = 3.75)
magnum-plugins>           [12,5] #3082ce5a, expected #2d81ca5b (Δ = 2.25)
magnum-plugins>           [10,5] #337fcc1e, expected #2b80cc1e (Δ = 2.25)
magnum-plugins>           [11,5] #2f80cc5b, expected #2d81ca5b (Δ = 1.25)
magnum-plugins>           [13,4] #3082ce5a, expected #2d82cc5a (Δ = 1.25)
magnum-plugins>           [10,4] #2f80cc5b, expected #2d81ca5b (Δ = 1.25)
magnum-plugins>           [13,3] #2f80cc5b, expected #2d82cc5a (Δ = 1.25)
magnum-plugins>           [10,3] #2f80cc5b, expected #2d81ca5b (Δ = 1.25)
magnum-plugins>           [12,2] #2f80cc5b, expected #2d82cc5a (Δ = 1.25)
magnum-plugins>     OK [04] load(*.svg, 133.6 DPI)
magnum-plugins>   FAIL [05] loadPremultipliedLinear() at /build/source/src/MagnumPlugins/PlutoSvgImporter/Test/PlutoSvgImporterTest.cpp:230
magnum-plugins>         Images *image and *pngImage have mean delta above threshold, actual 0.069987 but at most 0.069 expected. Max delta 2.75 is within threshold 2.75. Delta image:
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                    .~INN8M.    |
magnum-plugins>           |                    N::::::8    |
magnum-plugins>           |                    N::::::0    |
magnum-plugins>           |                    M::88~:     |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>         Top 10 out of 58 pixels above max/mean threshold:
magnum-plugins>           [26,11] #0206090b, expected #03080c10 (Δ = 2.75)
magnum-plugins>           [20,5] #0206090b, expected #03080c10 (Δ = 2.75)
magnum-plugins>           [24,11] #112f4a5c, expected #11314d61 (Δ = 2.5)
magnum-plugins>           [23,11] #112f4a5c, expected #11314d61 (Δ = 2.5)
magnum-plugins>           [20,8] #112f4a5c, expected #11314d61 (Δ = 2.5)
magnum-plugins>           [20,7] #112f4a5c, expected #11314d61 (Δ = 2.5)
magnum-plugins>           [25,11] #0c223542, expected #0c243846 (Δ = 2.25)
magnum-plugins>           [27,8] #112f4a5c, expected #11314d60 (Δ = 2.25)
magnum-plugins>           [24,4] #112f4a5c, expected #11314d60 (Δ = 2.25)
magnum-plugins>           [23,4] #112f4a5c, expected #11314d60 (Δ = 2.25)
magnum-plugins>     OK [06] loadInvalidAlphaMode()
magnum-plugins>     OK [07] svgz()
magnum-plugins>     OK [08] externalImageEmbedded()
magnum-plugins>  XFAIL [09] externalImage() at /build/source/src/MagnumPlugins/PlutoSvgImporter/Test/PlutoSvgImporterTest.cpp:281
magnum-plugins>         PlutoSVG doesn't fail with an error if an unknown file is referenced, silently ignores the reference instead. Expression !importer->openFile(Utility::Path::join(RESVGIMPORTER_TEST_DIR, "external.svg")) failed.
magnum-plugins>   FAIL [10] openMemory(data) at /build/source/src/MagnumPlugins/PlutoSvgImporter/Test/PlutoSvgImporterTest.cpp:315
magnum-plugins>         Images *image and Utility::Path::join(RESVGIMPORTER_TEST_DIR, "file.png") have mean delta above threshold, actual 0.155599 but at most 0.138 expected. Max delta 8.75 is within threshold 8.75. Delta image:
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                    NN~==:MN    |
magnum-plugins>           |                    =,,,,,,:    |
magnum-plugins>           |                    =,,,,,,~    |
magnum-plugins>           |                    MN,:::,     |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>         Top 10 out of 60 pixels above max/mean threshold:
magnum-plugins>           [26,11] #2e8bd00b, expected #3080bf10 (Δ = 8.75)
magnum-plugins>           [20,5] #2e8bd00b, expected #3080bf10 (Δ = 8.75)
magnum-plugins>           [21,11] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [27,10] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [20,10] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [21,4] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [24,11] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>           [23,11] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>           [20,8] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>           [20,7] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>   FAIL [11] openMemory(memory) at /build/source/src/MagnumPlugins/PlutoSvgImporter/Test/PlutoSvgImporterTest.cpp:315
magnum-plugins>         Images *image and Utility::Path::join(RESVGIMPORTER_TEST_DIR, "file.png") have mean delta above threshold, actual 0.155599 but at most 0.138 expected. Max delta 8.75 is within threshold 8.75. Delta image:
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>           |                    NN~==:MN    |
magnum-plugins>           |                    =,,,,,,:    |
magnum-plugins>           |                    =,,,,,,~    |
magnum-plugins>           |                    MN,:::,     |
magnum-plugins>           |                                |
magnum-plugins>           |                                |
magnum-plugins>         Top 10 out of 60 pixels above max/mean threshold:
magnum-plugins>           [26,11] #2e8bd00b, expected #3080bf10 (Δ = 8.75)
magnum-plugins>           [20,5] #2e8bd00b, expected #3080bf10 (Δ = 8.75)
magnum-plugins>           [21,11] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [27,10] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [20,10] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [21,4] #2e8bd00b, expected #2b80bf0c (Δ = 8)
magnum-plugins>           [24,11] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>           [23,11] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>           [20,8] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>           [20,7] #2f82cd5c, expected #2d81ca61 (Δ = 2.75)
magnum-plugins>     OK [12] openTwice()
magnum-plugins>     OK [13] importTwice()
magnum-plugins> Finished Magnum::Trade::Test::PlutoSvgImporterTest with 5 errors out of 42 checks. 4 failed checks are able to save diagnostic files, enable -S / --save-diagnostic to get them.
```
Faad2AudioImporterTest fails with:
```
magnum-plugins> 19/34 Test #10: Faad2AudioImporterTest ............***Failed    0.01 sec
magnum-plugins> Starting Magnum::Audio::Test::Faad2ImporterTest with 6 test cases...
magnum-plugins>     OK [1] empty()
magnum-plugins>   FAIL [2] error() at /build/source/src/MagnumPlugins/Faad2AudioImporter/Test/Faad2ImporterTest.cpp:94
magnum-plugins>         Values out and "Audio::Faad2Importer::openData(): decoding error\n" are not the same, actual is
magnum-plugins>         Audio::Faad2Importer::openData(): unsupported channel count 1 with 16 bits per sample
magnum-plugins> 
magnum-plugins>         but expected
magnum-plugins>         Audio::Faad2Importer::openData(): decoding error
magnum-plugins> 
magnum-plugins> Audio::Faad2Importer::openData(): unsupported channel count 1 with 16 bits per sample
magnum-plugins>   FAIL [3] mono() at /build/source/src/MagnumPlugins/Faad2AudioImporter/Test/Faad2ImporterTest.cpp:99
magnum-plugins>         Expression importer->openFile(Utility::Path::join(FAAD2AUDIOIMPORTER_TEST_DIR, "mono.aac")) failed.
magnum-plugins>     OK [4] stereo()
magnum-plugins> Audio::Faad2Importer::openData(): unsupported channel count 1 with 16 bits per sample
magnum-plugins>   FAIL [5] openTwice() at /build/source/src/MagnumPlugins/Faad2AudioImporter/Test/Faad2ImporterTest.cpp:152
magnum-plugins>         Expression importer->openFile(Utility::Path::join(FAAD2AUDIOIMPORTER_TEST_DIR, "mono.aac")) failed.
magnum-plugins> Audio::Faad2Importer::openData(): unsupported channel count 1 with 16 bits per sample
magnum-plugins>   FAIL [6] importTwice() at /build/source/src/MagnumPlugins/Faad2AudioImporter/Test/Faad2ImporterTest.cpp:160
magnum-plugins>         Expression importer->openFile(Utility::Path::join(FAAD2AUDIOIMPORTER_TEST_DIR, "mono.aac")) failed.
magnum-plugins> Finished Magnum::Audio::Test::Faad2ImporterTest with 4 errors out of 12 checks.
```
