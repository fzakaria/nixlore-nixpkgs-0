From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.3.0
Date: Fri, 03 Apr 2026 19:35:02 +0000
Message-ID: <496867.rc3034113105@nixpkgs.nixlore.dev>
In-Reply-To: <496867.rc3034103775@nixpkgs.nixlore.dev>
References: <496867@nixpkgs.nixlore.dev> <496867.rc3034103775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496867#discussion_r3034113105
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-vision/package.nix b/pkgs/by-name/al/alice-vision/package.nix
> @@ -0,0 +1,269 @@
> [...]
> +  ++ lib.optional enableApriltag apriltag
> +  ++ lib.optional enableCctag cctag
> +  ++ lib.optional enableMeshSDFilter openmesh
> +  ++ lib.optional enableONNX onnxruntime
> +  ++ lib.optional enableOpenCV opencv
> +  ++ lib.optional enableOpenGV opengv
> +  ++ lib.optional enablePopsift popsift
> +  ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;

though with this change, the build now fails with:
```console
       Last 25 log lines:
       > ** Use OpenGV for rig localization: 0
       > ** Use ONNX: 1
       > ** Use ONNX with CUDA: 0
       > 
       > 
       > -- EIGEN:
       > -- CERES: 2.1.0
       > -- FLANN: 1.9.1
       > -- CLP: 1.17.10
       > -- COINUTILS: 2.11.10
       > -- OSI: 0.108.11
       > -- LEMON:
       > -- E57FORMAT:
       > 
       > 
       > CMake Deprecation Warning at src/dependencies/vectorGraphics/CMakeLists.txt:1 (cmake_minimum_required):
       >   Compatibility with CMake < 3.10 will be removed from a future version of
       >   CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
```
i don't know how to fix this as i am not familiar with cmake.
