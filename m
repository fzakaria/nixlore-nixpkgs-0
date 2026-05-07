From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cuda: add cudaCapabilities argument
Date: Thu, 07 May 2026 01:14:38 +0000
Message-ID: <515928.c4393358534@nixpkgs.nixlore.dev>
In-Reply-To: <515928@nixpkgs.nixlore.dev>
References: <515928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515928#issuecomment-4393358534
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I raised a rev2 following your advice as best I could. lmk if your aligned :) 


Here is all the testing I did 

# 1. Both files parse
```bash
$ nix-instantiate --parse pkgs/top-level/release-lib.nix
({ matrix ? { }, nixpkgsArgs ? { __allowFileset = false; config = { allowAliases = false; allowUnfree = false; inHydra = true; }; }, packageSet ? (import /home/reap/Desktop/nixpkgs), scrubJobs ? true, supportedSystems, system ? (builtins).currentSystem }: (let inherit (lib) addMetaAttrs any filter flip genAttrs getAttrFromPath hydraJob id isDerivation mapAttrs mapAttrs' mapAttrsRecursive matchAttrs meta nameValuePair platforms recursiveUpdate subtractLists systems; _mapTestOnHelper = (f: (crossSystem: (mapAttrsRecursive (path: (metaPatterns: (testOnCross crossSystem metaPatterns (pkgs: (f (getAttrFromPath path pkgs))))))))); assertTrue = (bool: (if bool then ((pkgs).runCommand "evaluated-to-true" { } "touch $out") else ((pkgs).runCommand "evaluated-to-false" { } "false"))); crossMaintainers = [ ]; forAllSystems = (genAttrs supportedSystems); forMatchingSystems = (metaPatterns: (genAttrs (supportedMatches metaPatterns))); getPlatforms = (drv: (drv).meta.hydraPlatforms or ((subtractLists (drv).meta.badPlatforms or ([ ]) (drv).meta.platforms or (supportedSystems)))); hydraJob' = (if scrubJobs then hydraJob else id); lib = (import /home/reap/Desktop/nixpkgs/lib); mapTestOn = (_mapTestOnHelper id null); mapTestOnCross = (_mapTestOnHelper (addMetaAttrs { maintainers = crossMaintainers; })); mapTestOnMatrix = (mapAttrsRecursive (path: (metaPatterns: (testOnMatrix metaPatterns (pkgs: (getAttrFromPath path pkgs)))))); mkPkgsFor = (crossSystem: (let packageSet' = (args: (packageSet (args // ({ inherit crossSystem; } // nixpkgsArgs)))); pkgs_aarch64_darwin = (packageSet' { system = "aarch64-darwin"; }); pkgs_aarch64_linux = (packageSet' { system = "aarch64-linux"; }); pkgs_armv6l_linux = (packageSet' { system = "armv6l-linux"; }); pkgs_armv7l_linux = (packageSet' { system = "armv7l-linux"; }); pkgs_i686_cygwin = (packageSet' { system = "i686-cygwin"; }); pkgs_i686_freebsd = (packageSet' { system = "i686-freebsd"; }); pkgs_i686_linux = (packageSet' { system = "i686-linux"; }); pkgs_riscv64_linux = (packageSet' { system = "riscv64-linux"; }); pkgs_x86_64_cygwin = (packageSet' { system = "x86_64-cygwin"; }); pkgs_x86_64_darwin = (packageSet' { system = "x86_64-darwin"; }); pkgs_x86_64_freebsd = (packageSet' { system = "x86_64-freebsd"; }); pkgs_x86_64_linux = (packageSet' { system = "x86_64-linux"; }); in (system: (if (system == "x86_64-linux") then pkgs_x86_64_linux else (if (system == "i686-linux") then pkgs_i686_linux else (if (system == "aarch64-linux") then pkgs_aarch64_linux else (if (system == "riscv64-linux") then pkgs_riscv64_linux else (if (system == "aarch64-darwin") then pkgs_aarch64_darwin else (if (system == "armv6l-linux") then pkgs_armv6l_linux else (if (system == "armv7l-linux") then pkgs_armv7l_linux else (if (system == "x86_64-darwin") then pkgs_x86_64_darwin else (if (system == "x86_64-freebsd") then pkgs_x86_64_freebsd else (if (system == "i686-freebsd") then pkgs_i686_freebsd else (if (system == "i686-cygwin") then pkgs_i686_cygwin else (if (system == "x86_64-cygwin") then pkgs_x86_64_cygwin else (abort ("unsupported system type: " + system))))))))))))))))); packagePlatforms = (recursiveMapPackages getPlatforms); pkgs = (packageSet (recursiveUpdate { inherit system; config = { allowUnsupportedSystem = true; }; } nixpkgsArgs)); pkgsFor = (pkgsForCross null); pkgsForCross = (let examplesByConfig = (flip mapAttrs' (systems).examples (_: (crossSystem: (nameValuePair (crossSystem).config { inherit crossSystem; pkgsFor = (mkPkgsFor crossSystem); })))); native = (mkPkgsFor null); in (crossSystem: (let candidate = (examplesByConfig)."${(crossSystem).config}" or (null); in (if (crossSystem == null) then native else (if ((candidate != null) && (matchAttrs crossSystem (candidate).crossSystem)) then (candidate).pkgsFor else (mkPkgsFor crossSystem)))))); pkgsForMatrix = (mapAttrs (system: (mapAttrs (_: (configOverlay: (packageSet (recursiveUpdate ({ inherit system; crossSystem = null; } // nixpkgsArgs) { config = configOverlay; })))))) matrix); recursiveMapPackages = (f: (mapAttrs (name: (value: (if (isDerivation value) then (f value) else (if ((value).recurseForDerivations or (false) || (value).recurseForRelease or (false)) then (recursiveMapPackages f value) else [ ])))))); supportedMatches = (let supportedPlatforms = (map (system: ((systems).elaborate { inherit system; })) supportedSystems); in (metaPatterns: (let anyMatch = (platform: (any ((meta).platformMatch platform) metaPatterns)); matchingPlatforms = (filter anyMatch supportedPlatforms); in (map ({ system, ... }: system) matchingPlatforms)))); testOn = (testOnCross null); testOnCross = (crossSystem: (metaPatterns: (f: (forMatchingSystems metaPatterns (system: (hydraJob' (f (pkgsForCross crossSystem system)))))))); testOnMatrix = (metaPatterns: (f: (forMatchingSystems metaPatterns (system: (if ((matrix)."${system}" or ({ }) == { }) then (hydraJob' (f (pkgsFor system))) else (mapAttrs (_: (pkgs: (hydraJob' (f pkgs)))) (pkgsForMatrix)."${system}")))))); in { inherit assertTrue forAllSystems forMatchingSystems getPlatforms hydraJob' lib mapTestOn mapTestOnCross mapTestOnMatrix packagePlatforms pkgs pkgsFor pkgsForCross pkgsForMatrix recursiveMapPackages supportedMatches testOn testOnCross testOnMatrix; inherit (platforms) all cygwin darwin linux unix; }))

$ nix-instantiate --parse pkgs/top-level/release-cuda.nix
(let cudaLib = ((import /home/reap/Desktop/nixpkgs/pkgs/development/cuda-modules/_cuda)).lib; lib = (import /home/reap/Desktop/nixpkgs/lib); in ({ cudaCapabilities ? { aarch64-linux = [ ("8.7") ]; x86_64-linux = [ ("8.0") ("8.6") ("8.9") ("9.0") ]; }, nixpkgsArgs ? { __allowFileset = false; config = { allowAliases = false; allowUnfreePredicate = (cudaLib).allowUnfreeCudaPredicate; inHydra = true; "${(variant + "Support")}" = true; }; }, supportedSystems ? [ ("x86_64-linux") ("aarch64-linux") ], variant ? "cuda", ... } @ args: assert ((builtins).elem variant [ ("cuda") ("rocm") (null) ]); (let inherit (release-lib) linux mapTestOnMatrix packagePlatforms pkgs; allPackagePlatforms = ((lib).recursiveUpdate autoPackagePlatforms explicitPackagePlatforms); autoPackagePlatforms = ((lib).genAttrs autoPackageSets (pset: (packagePlatforms (pkgs)."${pset}"))); autoPackageSets = ((builtins).filter ((lib).strings.hasPrefix "cudaPackages") ((builtins).attrNames pkgs)); explicitPackagePlatforms = { blas = linux; blender = linux; cctag = linux; cholmod-extra = linux; colmap = linux; ctranslate2 = linux; faiss = linux; ffmpeg-full = linux; firefox = linux; firefox-beta = linux; firefox-beta-unwrapped = linux; firefox-devedition = linux; firefox-devedition-unwrapped = linux; firefox-unwrapped = linux; freecad = linux; gimp = linux; gpu-screen-recorder = linux; gst_all_1 = { gst-plugins-bad = linux; }; jellyfin-ffmpeg = linux; kdePackages = { kdenlive = linux; }; krita = linux; lapack = linux; lightgbm = linux; llama-cpp = linux; magma = linux; meshlab = linux; mistral-rs = linux; monado = linux; mpich = linux; noisetorch = linux; obs-studio-plugins = { obs-backgroundremoval = linux; }; octave = linux; ollama = linux; onnxruntime = linux; opencv = linux; openmpi = linux; openmvg = linux; openmvs = linux; opentrack = linux; openvino = linux; pixinsight = linux; python3Packages = { catboost = linux; cupy = linux; faiss = linux; faster-whisper = linux; flashinfer = linux; flax = linux; gpt-2-simple = linux; grad-cam = linux; jax = linux; jaxlib = linux; keras = linux; kornia = linux; mmcv = linux; mxnet = linux; numpy = linux; onnx = linux; openai-whisper = linux; opencv4 = linux; opencv4Full = linux; opensfm = linux; pycuda = linux; pymc = linux; pyrealsense2WithCuda = linux; pytorch-lightning = linux; scikit-image = linux; scikit-learn = linux; scipy = linux; spacy-transformers = linux; tensorflow = linux; tensorflow-probability = linux; tesserocr = linux; tiny-cuda-nn = linux; torch = linux; torchaudio = linux; torchvision = linux; transformers = linux; triton = linux; ttstokenizer = linux; vidstab = linux; vllm = linux; }; qgis = linux; rtabmap = linux; saga = linux; suitesparse = linux; sunshine = linux; thunderbird = linux; thunderbird-unwrapped = linux; truecrack-cuda = linux; tts = linux; ucx = linux; ueberzugpp = linux; wyoming-faster-whisper = linux; xgboost = linux; }; jobs = (mapTestOnMatrix allPackagePlatforms); matrix = ((lib).optionalAttrs (variant == "cuda") ((lib).mapAttrs (_: (caps: ((lib).listToAttrs (map (cap: { name = ((cudaLib).mkRealArchitecture cap); value = { cudaCapabilities = [ (cap) ]; cudaForwardCompat = false; }; }) caps)))) cudaCapabilities)); mkReleaseLib = (import /home/reap/Desktop/nixpkgs/pkgs/top-level/release-lib.nix); release-lib = (mkReleaseLib ({ inherit matrix nixpkgsArgs supportedSystems; } // ((lib).intersectAttrs ((lib).functionArgs mkReleaseLib) args))); in jobs)))
```

# 2. Top-level attrs of release-cuda.nix preserved (cudaPackages* still listed)
```bash
$ nix-instantiate --eval --strict --expr 'builtins.attrNames (import ./pkgs/top-level/release-cuda.nix {})' | tr ' ' '\n' | grep cudaPackages
"cudaPackages"
"cudaPackages_12"
"cudaPackages_12_6"
"cudaPackages_12_8"
"cudaPackages_12_9"
"cudaPackages_13"
"cudaPackages_13_0"
"cudaPackages_13_1"
"cudaPackages_13_2"
```

# 3. matrix attrpath resolves on aarch64-linux (Jetson Orin)
```bash
$ nix-instantiate ./pkgs/top-level/release-cuda.nix --arg supportedSystems '["aarch64-linux"]' -A cudaPackages.cuda_cudart.aarch64-linux.sm_87
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/gbp16dalky3py4x2m6kfkd33fwgb6nb9-cuda12.9-cuda_cudart-12.9.79.drv
```

# 4. matrix attrpath resolves on x86_64-linux
```bash
$ nix-instantiate ./pkgs/top-level/release-cuda.nix --arg supportedSystems '["x86_64-linux"]' -A cudaPackages.cuda_cudart.x86_64-linux.sm_89
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/66cjal8iyf8ah2a929kxrhan5v95xh4z-cuda12.9-cuda_cudart-12.9.79.drv
```

# 5. LEGACY (matrix empty via variant=rocm): 2-level shape still works
```bash
$ nix-instantiate ./pkgs/top-level/release-cuda.nix --arg supportedSystems '["x86_64-linux"]' --argstr variant rocm -A blas.x86_64-linux
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/l16f24j96ja5a91q9r0i01crwa3g1507-blas-3.drv
```

# 6. omitting aarch64-linux from cudaCapabilities falls back to legacy 2-level shape for that system only
```bash
$ nix-instantiate ./pkgs/top-level/release-cuda.nix --arg supportedSystems '["x86_64-linux" "aarch64-linux"]' --arg cudaCapabilities '{ "x86_64-linux" = ["8.0"]; }' -A cudaPackages.cuda_cudart.aarch64-linux
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/pigksq5nf494rivck9rrb5ak03chcn8z-cuda12.9-cuda_cudart-12.9.79.drv
```

# 7. NON-CUDA users of release-lib unaffected
```bash
$ nix-instantiate ./nixos/release-small.nix -A nixpkgs.tarball
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/fj7149q926gaa94c8qab0f4kf9ci8cdm-nixpkgs-tarball-26.05pre56789.gfedcba.drv
```
