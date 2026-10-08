From: "KanagawaMarcos" <KanagawaMarcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Thu, 08 Oct 2026 21:05:20 +0000
Message-ID: <565611.rc4224124346@nixpkgs.nixlore.dev>
In-Reply-To: <565611.rc4115847326@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.rc4115847326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4224124346
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uvtools/package.nix b/pkgs/by-name/uv/uvtools/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    license = lib.licenses.agpl3Plus;
> +    mainProgram = "UVtools";
> +    maintainers = with lib.maintainers; [ kanagawamarcos ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    # build/platforms/*/libcvextern.so is a prebuilt native OpenCV wrapper

Done — `libcvextern.so` is now built from source.

`emgucv` is a new package that builds it, and `uvtools` uses that instead of any prebuilt binary.

**How it builds.** Emgu CV builds OpenCV inside its own tree: the root `CMakeLists.txt` pulls the `opencv` submodule in with `ADD_SUBDIRECTORY` and `Emgu.CV.Extern` links against the targets it defines (it also reaches into `${CMAKE_BINARY_DIR}/opencv/...`), so the `opencv` package cannot be substituted for it. The derivation therefore fetches emgucv `4.13.0` plus the `opencv` submodule revision that tag records, and configures the same *mini* profile upstream publishes as the `Emgu.CV.runtime.mini.*` packages (`platforms/ubuntu/24.04/cmake_configure mini`): OpenCV linked statically, no tesseract or freetype, and `dnn`, `features2d`, `flann`, `gapi`, `ml`, `photo` and `video` left out. Two deliberate departures from that profile, both away from vendored code:

- the image codecs come from Nixpkgs rather than OpenCV's bundled copies, so the library ends up with ordinary `DT_NEEDED` entries on `libpng`, `libjpeg`, `libtiff`, `libwebp`, `libopenjp2` and `libz`;
- `libgeotiff` is the Nixpkgs one. emgucv carries a 2010-era fork of libgeotiff 1.4.0 that no longer compiles with GCC 14+ (`-Wimplicit-function-declaration`, `-Wint-conversion`), and `Emgu.CV.Extern` already prefers a system copy when it finds one.

`WITH_IPP` is off because it downloads ippicv, and `WITH_PROTOBUF` is off since only the (disabled) `dnn` module uses it. Upstream's own `tests/cvextern_test` runs as the check phase, which exercises the vector and quaternion helpers, `matchTemplate` and the `UMat` path.

**What uvtools drops.** Both prebuilt sources: `build/platforms/*/libcvextern.so` and the `Emgu.CV.runtime.mini.{windows,ubuntu-24.04-x64,macos}` package references, which takes six prebuilt-binary entries out of `deps.json`. `meta.sourceProvenance` is gone, and the output now contains exactly one `libcvextern.so` — the one built here.

**This also fixes the aarch64-linux failure** the bot reported. The vendored `linux-arm64` blob needs `libz.so.1` and cannot find it during `checkPhase`, because `autoPatchelfHook` only runs in `postFixup` — so all 82 tests that touch OpenCV failed with `DllNotFoundException`. The library built here has an absolute RPATH and loads fine. I can only build x86_64-linux locally, so I'd appreciate another bot run for aarch64.

**One thing worth flagging:** the vendored blob was also stale with respect to the managed assembly. `Emgu.CV` 4.13.0.5924 declares `cveBackgroundSubtractorApply1`/`Apply2`, `cveEstimateTranslation2D`, `cveFindTransformECCWithMask` and `cvePhaseCorrelateIterative`, none of which `build/platforms/linux-x64/libcvextern.so` exports. Tag `4.13.0` is at commit count 5924, i.e. exactly the revision the NuGet version string refers to, so the library built from it matches the managed side; comparing exported `cve*` symbols, the new one is a superset of the blob apart from `cveBackgroundSubtractorUpdate`, which no longer exists in that version and which nothing P/Invokes.

**Retested on x86_64-linux:** all 117 upstream tests pass, `auto-patchelf: 0 dependencies could not be satisfied`, `UVtoolsCmd print-issues` on `UVtools_demo_file.sl1s` reports the same 12 suction cups with the same volumes and bounding boxes as before, `convert ... Chitubox` round-trips and reopens with a coherent header, the PNG/TIFF/JPEG 2000/BMP export paths all work, and the GUI opens the demo file and renders it.
