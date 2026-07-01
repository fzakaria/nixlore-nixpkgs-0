From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] koboldcpp: fix runtime and platform support
Date: Wed, 01 Jul 2026 09:26:34 +0000
Message-ID: <537338.patch.8404e1d6e530@nixpkgs.nixlore.dev>
In-Reply-To: <537338@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338/commits/8404e1d6e53084e62cf1a7ff6fd1603af63d0717
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ko/koboldcpp/nixos-runtime-paths.patch    | 109 +++++++
 pkgs/by-name/ko/koboldcpp/package.nix         | 304 +++++++++++-------
 2 files changed, 297 insertions(+), 116 deletions(-)
 create mode 100644 pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch

diff --git a/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch b/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch
new file mode 100644
index 000000000000..5314c0296ef7
--- /dev/null
+++ b/pkgs/by-name/ko/koboldcpp/nixos-runtime-paths.patch
@@ -0,0 +1,109 @@
+--- a/koboldcpp.py
++++ b/koboldcpp.py
+@@ -5080,8 +5080,7 @@
+         if os.name == "posix" and "DISPLAY" in os.environ:  # UNIX-like systems
+             clean_env = os.environ.copy()
+             clean_env.pop("LD_LIBRARY_PATH", None)
+-            clean_env["PATH"] = "/usr/bin:/bin"
+-            result = subprocess.run(["/usr/bin/env", "xdg-open", target_url], check=True, env=clean_env)
++            result = subprocess.run(["xdg-open", target_url], check=True, env=clean_env)
+             if result.returncode == 0:
+                 return  # fallback successful
+         raise RuntimeError("no xdg-open")
+@@ -8181,8 +8180,7 @@
+         try: # Run `zenity --help` and pipe to grep
+             sc_clean_env = os.environ.copy()
+             sc_clean_env.pop("LD_LIBRARY_PATH", None)
+-            sc_clean_env["PATH"] = "/usr/bin:/bin"
+-            scargs = ['/usr/bin/env', zenity_bin, '--help']
++            scargs = [zenity_bin, '--help']
+             result = subprocess.run(scargs, env=sc_clean_env, capture_output=True, text=True, encoding="utf-8", timeout=10)
+ 
+             if result.returncode == 0 and "--file" in result.stdout:
+@@ -8198,7 +8196,7 @@
+         raise Exception("Zenity not working correctly, falling back to TK GUI.")
+ 
+     # Build args based on keywords
+-    args = ['/usr/bin/env', zenity_bin, ('--file' if using_yad else '--file-selection')]
++    args = [zenity_bin, ('--file' if using_yad else '--file-selection')]
+     for k, v in kwargs.items():
+         if v is True:
+             args.append(f'--{k.replace("_", "-").strip("-")}')
+@@ -8227,7 +8225,6 @@
+ 
+     clean_env = os.environ.copy()
+     clean_env.pop("LD_LIBRARY_PATH", None)
+-    clean_env["PATH"] = "/usr/bin:/bin"
+ 
+     procres = subprocess.run(
+         args,
+@@ -9742,7 +9739,7 @@
+             if sys.platform == "linux":
+                 # Create an unnamed pipe, launch a terminal that reads from the read-end FD
+                 r, w = os.pipe()
+-                extra_terminal_process = subprocess.Popen(["xterm", "-hold","-e", f"bash -c 'cat <&{r}'"], pass_fds=[r])
++                extra_terminal_process = subprocess.Popen(["xterm", "-hold", "-e", "@shell@", "-c", f"@cat@ <&{r}"], pass_fds=[r])
+                 writer = os.fdopen(w, "w", buffering=1)
+                 redirector = StdoutRedirector(writer)
+                 sys.stdout = redirector
+@@ -12133,7 +12133,9 @@
+     try:
+         global sslvalid
+         httpsaffix = ("https" if sslvalid else "http")
+-        tunnelbinary = None
++        tunnelbinary = shutil.which("cloudflared")
++        if not tunnelbinary:
++            raise RuntimeError("cloudflared is required for --remotetunnel")
+ 
+         def run_tunnel():
+             tunnelproc = None
+@@ -12158,7 +12160,6 @@
+             if sys.platform == "linux":
+                 clean_env = os.environ.copy()
+                 clean_env.pop("LD_LIBRARY_PATH", None)
+-                clean_env["PATH"] = "/usr/bin:/bin"
+                 tunnelproc = subprocess.Popen(tunnelcmd, text=True, encoding='utf-8', stdout=subprocess.DEVNULL, stderr=subprocess.PIPE, env=clean_env)
+             else:
+                 tunnelproc = subprocess.Popen(tunnelcmd, text=True, encoding='utf-8', stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
+@@ -12197,32 +12198,6 @@
+             time.sleep(0.5)
+             tunnelproc.wait()
+ 
+-        if os.name == 'nt':
+-            tunnelbinary = downloader_internal("https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe", "cloudflared.exe", True, 500000)
+-        elif sys.platform == "darwin":
+-            if platform.machine().lower() in ("arm64", "aarch64"):
+-                archive = downloader_internal("https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-darwin-arm64.tgz", "cloudflared-darwin-arm64.tgz", True, 500000)
+-            else:
+-                archive = downloader_internal("https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-darwin-amd64.tgz", "cloudflared-darwin-amd64.tgz", True, 500000)
+-            if not archive:
+-                raise RuntimeError("Could not download cloudflared")
+-            tunnel_dir = os.path.dirname(os.path.abspath(archive))
+-            subprocess.run(["tar", "-xzf", archive, "-C", tunnel_dir], check=True)
+-            tunnelbinary = os.path.join(tunnel_dir, "cloudflared")
+-            subprocess.run(["chmod", "+x", tunnelbinary], check=True)
+-        elif sys.platform == "linux" and platform.machine().lower() == "aarch64":
+-            tunnelbinary = downloader_internal("https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-arm64", "cloudflared-linux-arm64", True, 500000)
+-            if tunnelbinary:
+-                subprocess.run(["chmod", "+x", tunnelbinary], check=True)
+-        else:
+-            tunnelbinary = downloader_internal("https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64", "cloudflared-linux-amd64", True, 500000)
+-            if tunnelbinary:
+-                subprocess.run(["chmod", "+x", tunnelbinary], check=True)
+-
+-        if not tunnelbinary:
+-            raise RuntimeError("Could not download cloudflared")
+-
+-        tunnelbinary = os.path.abspath(tunnelbinary)
+         print("Attempting to start tunnel thread...", flush=True)
+         tunnel_thread = threading.Thread(target=run_tunnel)
+         tunnel_thread.start()
+@@ -12612,7 +12593,7 @@
+     if args.onready:
+         def onready_subprocess():
+             print("Starting Post-Load subprocess...")
+-            subprocess.run(args.onready, shell=True)
++            subprocess.run(args.onready, shell=True, executable="@shell@")
+         timer_thread = threading.Timer(1, onready_subprocess) #1 second delay
+         timer_thread.start()
+ 
diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index d19281b71ae9..ad543ffa0844 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -1,13 +1,17 @@
 {
   lib,
   buildEnv,
+  buildPackages,
+  cacert,
+  cloudflared,
+  coreutils,
+  curl,
   fetchFromGitHub,
   stdenv,
-  makeWrapper,
+  runtimeShell,
+  replaceVars,
   python3Packages,
-  tk,
   autoAddDriverRunpath,
-  addDriverRunpath,
 
   koboldLiteSupport ? true,
 
@@ -23,8 +27,11 @@
   vulkanSupport ? false,
   vulkan-loader,
   shaderc,
+  vulkan-tools,
   metalSupport ? false,
   nix-update-script,
+  xdg-utils,
+  xterm,
 }:
 
 assert lib.assertMsg (!(cublasSupport && rocmSupport)) ''
@@ -32,48 +39,45 @@ assert lib.assertMsg (!(cublasSupport && rocmSupport)) ''
 '';
 
 let
-  version = "1.124";
-
-  src = fetchFromGitHub {
-    owner = "LostRuins";
-    repo = "koboldcpp";
-    tag = "v${version}";
-    hash = "sha256-fkr+932D9nehpikiFi04lgiAqbyllnx0qKmieazzJHw=";
-  };
+  platformMakeFlags = [
+    "UNAME_S=${stdenv.hostPlatform.uname.system}"
+    "UNAME_M=${stdenv.hostPlatform.uname.processor}"
+    "UNAME_P=${stdenv.hostPlatform.uname.processor}"
+    "UNAME_O=${stdenv.hostPlatform.uname.system}"
+    # Do not specialize portable binaries for the build machine's POWER CPU
+    "POWER9_M="
+    "LLAMA_PORTABLE=1"
+  ];
 
   cudaMaxArch =
     let
-      cudaMaxCapability = lib.removeSuffix "a" (
-        cudaPackages.flags.dropDots (lib.last cudaPackages.flags.cudaCapabilities)
-      );
+      cudaArchitectures = map (
+        capability:
+        lib.toInt (cudaPackages.flags.dropDots (lib.removeSuffix "f" (lib.removeSuffix "a" capability)))
+      ) cudaPackages.flags.cudaCapabilities;
     in
-    "${cudaMaxCapability}0";
-
-  libraryPathWrapperArgs =
-    lib.optionals (cublasSupport && stdenv.hostPlatform.isLinux) [
-      "--prefix"
-      "LD_LIBRARY_PATH"
-      ":"
-      (lib.makeLibraryPath [ addDriverRunpath.driverLink ])
-    ]
-    ++ lib.optionals (rocmSupport && stdenv.hostPlatform.isLinux) [
-      "--prefix"
-      "LD_LIBRARY_PATH"
-      ":"
-      "${rocmPath}/lib"
-      "--set-default"
-      "HIP_PATH"
-      "${rocmPath}"
-      "--set-default"
-      "ROCM_PATH"
-      "${rocmPath}"
-    ];
+    # KCPP_LIMIT_CUDA_MAX_ARCH uses CUDA's numeric architecture encoding
+    # (8.9 -> 89 -> 890). Take the numeric maximum because the capability
+    # list need not be sorted, then convert it to a Makefile flag value
+    toString (10 * lib.foldl' lib.max 0 cudaArchitectures);
 
-  # The Makefile expects a single ROCM_PATH that provides hipconfig,
-  # hipcc, amdhip64, hipblas, and rocblas. clr ships hipconfig plus the
-  # HIP/LLVM compiler, but hipconfig is wrapped with ROCM_PATH=clr so
-  # `hipconfig -C` never emits hipblas/rocblas/hipblas-common include
-  # flags
+  libraryPathWrapperArgs = lib.optionals (rocmSupport && stdenv.hostPlatform.isLinux) [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${rocmPath}/lib"
+    "--set-default"
+    "HIP_PATH"
+    "${rocmPath}"
+    "--set-default"
+    "ROCM_PATH"
+    "${rocmPath}"
+  ];
+
+  # The Makefile expects a single ROCM_PATH that provides hipconfig, hipcc,
+  # amdhip64, hipblas, and rocblas. clr ships hipconfig plus the HIP/LLVM
+  # compiler, but hipconfig is wrapped with ROCM_PATH=clr so `hipconfig -C`
+  # never emits hipblas/rocblas/hipblas-common include flags
   rocmBuildInputs = with rocmPackages; [
     clr
     hipblas
@@ -86,13 +90,27 @@ let
     paths = rocmBuildInputs;
   };
 
-  runtimePath = [ tk ];
+  runtimePath = [
+    cloudflared
+    curl
+  ]
+  ++ lib.optionals rocmSupport [ rocmPackages.rocminfo ]
+  ++ lib.optionals vulkanSupport [
+    vulkan-tools
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    xdg-utils
+    xterm
+  ];
 
   makeWrapperArgs = [
     "--prefix"
     "PATH"
     ":"
     (lib.makeBinPath runtimePath)
+    "--set-default"
+    "SSL_CERT_FILE"
+    "${cacert}/etc/ssl/certs/ca-bundle.crt"
   ]
   ++ libraryPathWrapperArgs;
 
@@ -121,40 +139,78 @@ let
     else
       stdenv;
 
-  metalFailsafe = stdenv.mkDerivation {
-    pname = "koboldcpp-macos-failsafe";
-    inherit src version;
+  metalFailsafe =
+    { src, version }:
+    stdenv.mkDerivation {
+      pname = "koboldcpp-macos-failsafe";
+      inherit src version;
 
-    __structuredAttrs = true;
-    strictDeps = true;
+      __structuredAttrs = true;
+      strictDeps = true;
 
-    enableParallelBuilding = true;
-    makeFlags = [ "LLAMA_PORTABLE=1" ];
-    buildFlags = [ "koboldcpp_macos_failsafe" ];
+      enableParallelBuilding = true;
+      makeFlags = platformMakeFlags;
+      buildFlags = [ "koboldcpp_macos_failsafe" ];
 
-    installPhase = ''
-      runHook preInstall
+      installPhase = ''
+        runHook preInstall
 
-      install -Dm755 koboldcpp_macos_failsafe.so \
-        "$out/lib/koboldcpp_failsafe.so"
+        install -Dm755 koboldcpp_macos_failsafe.so \
+          "$out/lib/koboldcpp_failsafe.so"
 
-      runHook postInstall
-    '';
-  };
+        runHook postInstall
+      '';
+    };
 
   builtLibraries = if metalSupport then lib.remove "koboldcpp_failsafe" libraries else libraries;
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  inherit src version;
+  version = "1.124";
+
+  src = fetchFromGitHub {
+    owner = "LostRuins";
+    repo = "koboldcpp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fkr+932D9nehpikiFi04lgiAqbyllnx0qKmieazzJHw=";
+  };
 
   __structuredAttrs = true;
   strictDeps = true;
+  patches = [
+    (replaceVars ./nixos-runtime-paths.patch {
+      shell = runtimeShell;
+      cat = lib.getExe' coreutils "cat";
+    })
+  ];
 
+  postPatch = lib.concatStringsSep "\n" [
+    ''
+      substituteInPlace kcpp_agent.py \
+        --replace-fail 'shutil.which("sh")' '"${runtimeShell}"'
+    ''
+    (lib.optionalString vulkanSupport ''
+      # Shader generators run on the build platform and need no target libraries
+      ${lib.concatMapStringsSep "\n"
+        (define: ''
+          substituteInPlace Makefile \
+            --replace-fail '$(CXX) $(CXXFLAGS) $(${define}) $(filter-out %.h,$^) -o $@ $(LDFLAGS)' \
+              '${lib.getExe' buildPackages.stdenv.cc "c++"} -std=c++17 -O3 -pthread $(${define}) $(filter-out %.h,$^) -o $@'
+        '')
+        [
+          "VKGEN_NOEXT_ADD"
+          "VKGEN_NOEXT_FORCE"
+        ]
+      }
+    '')
+    # Prefer nixpkgs shaderc's glslc over the bundled binary
+    ''
+      rm -f kcpp_src/bin/glslc-linux
+    ''
+  ];
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
-    makeWrapper
     python3Packages.wrapPython
   ]
   ++ lib.optionals cublasSupport [
@@ -164,23 +220,29 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals rocmSupport [ rocmPackages.clr ]
   ++ lib.optionals vulkanSupport [ shaderc ];
 
-  pythonInputs = builtins.attrValues { inherit (python3Packages) tkinter customtkinter packaging; };
+  pythonPath = builtins.attrValues {
+    inherit (python3Packages)
+      customtkinter
+      darkdetect
+      jinja2
+      psutil
+      tkinter
+      ;
+  };
 
-  buildInputs = [
-    tk
-  ]
-  ++ finalAttrs.pythonInputs
-  ++ lib.optionals cublasSupport [
-    cudaPackages.libcublas
-    cudaPackages.cuda_cudart
-    cudaPackages.cccl
-  ]
-  ++ lib.optionals rocmSupport rocmBuildInputs
-  ++ lib.optionals vulkanSupport [
-    vulkan-loader
-  ];
+  buildInputs =
+    finalAttrs.pythonPath
+    ++ lib.optionals cublasSupport [
+      cudaPackages.libcublas
+      cudaPackages.cuda_cudart
+      cudaPackages.cccl
+    ]
+    ++ lib.optionals rocmSupport rocmBuildInputs
+    ++ lib.optionals vulkanSupport [
+      vulkan-loader
+    ];
 
-  pythonPath = finalAttrs.pythonInputs;
+  inherit makeWrapperArgs;
 
   env =
     lib.optionalAttrs rocmSupport {
@@ -193,57 +255,62 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       LLAMA_USE_BUNDLED_GLSLC = "";
     };
 
-  makeFlags = [
-    "LLAMA_PORTABLE=1"
-  ]
-  ++ lib.optionals cublasSupport [
-    "LLAMA_CUBLAS=1"
-    "CUBLAS_FLAGS=-DGGML_USE_CUDA"
-    "CUBLASLD_FLAGS=-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs -lcuda -lcublas -lcudart -lcublasLt -lpthread -ldl -lrt"
-    "NVCCFLAGS=--forward-unknown-to-host-compiler -use_fast_math -extended-lambda -Wno-deprecated-gpu-targets -DKCPP_LIMIT_CUDA_MAX_ARCH=${cudaMaxArch} ${cudaPackages.flags.gencodeString}"
-  ]
-  ++ lib.optionals rocmSupport [
-    "LLAMA_HIPBLAS=1"
-    "ROCM_PATH=${rocmPath}"
-    "HCC=${rocmPath}/bin/hipcc"
-    "HCXX=${rocmPath}/bin/hipcc"
-    "GPU_TARGETS=${builtins.concatStringsSep " " rocmGpuTargets}"
-  ]
-  ++ lib.optionals vulkanSupport [
-    "LLAMA_VULKAN=1"
-    "LLAMA_USE_BUNDLED_GLSLC="
-  ]
-  ++ lib.optionals metalSupport [ "LLAMA_METAL=1" ];
+  makeFlags =
+    platformMakeFlags
+    ++ lib.optionals cublasSupport [
+      "LLAMA_CUBLAS=1"
+      "CUBLAS_FLAGS=-DGGML_USE_CUDA"
+      "CUBLASLD_FLAGS=-L${lib.getOutput "stubs" cudaPackages.cuda_cudart}/lib/stubs -lcuda -lcublas -lcudart -lcublasLt -lpthread -ldl -lrt"
+      "NVCCFLAGS=--forward-unknown-to-host-compiler -use_fast_math -extended-lambda -Wno-deprecated-gpu-targets -DKCPP_LIMIT_CUDA_MAX_ARCH=${cudaMaxArch} ${cudaPackages.flags.gencodeString}"
+    ]
+    ++ lib.optionals rocmSupport [
+      "LLAMA_HIPBLAS=1"
+      "ROCM_PATH=${rocmPath}"
+      "HCC=${rocmPath}/bin/hipcc"
+      "HCXX=${rocmPath}/bin/hipcc"
+      "GPU_TARGETS=${builtins.concatStringsSep " " rocmGpuTargets}"
+    ]
+    ++ lib.optionals vulkanSupport [
+      "LLAMA_VULKAN=1"
+      "LLAMA_USE_BUNDLED_GLSLC="
+    ]
+    ++ lib.optionals metalSupport [ "LLAMA_METAL=1" ];
 
   buildFlags = builtLibraries;
 
-  installPhase = ''
-    runHook preInstall
+  installPhase = lib.concatStringsSep "\n" [
+    ''
+      runHook preInstall
 
-    mkdir -p "$out/bin"
+      installDir="$out/libexec/koboldcpp"
+      mkdir -p "$installDir" "$out/bin"
 
-    install -Dm755 koboldcpp.py "$out/bin/koboldcpp.unwrapped"
-    install -Dm644 kcpp_agent.py "$out/bin/kcpp_agent.py"
-    install -Dm755 ${lib.escapeShellArgs (map (library: "${library}.so") builtLibraries)} "$out/bin"
-    cp -r embd_res "$out/bin"
+      install -Dm755 koboldcpp.py "$installDir/koboldcpp"
+      install -m644 kcpp_src/json_to_gbnf.py kcpp_agent.py -t "$installDir"
+      install -Dm755 ${lib.escapeShellArgs (map (library: "${library}.so") builtLibraries)} "$installDir"
+      cp -r --no-preserve=mode embd_res kcpp_adapters -t "$installDir"
+    ''
 
-    ${lib.optionalString metalSupport ''
-      install -Dm755 ${metalFailsafe}/lib/koboldcpp_failsafe.so "$out/bin"
-      cp -r --no-preserve=mode kernels "$out/bin"
-    ''}
+    (lib.optionalString metalSupport ''
+      install -Dm755 ${
+        metalFailsafe { inherit (finalAttrs) src version; }
+      }/lib/koboldcpp_failsafe.so "$installDir"
+      cp -r --no-preserve=mode kernels "$installDir"
+    '')
 
-    ${lib.optionalString (!koboldLiteSupport) ''
-      rm "$out/bin/embd_res/kcpp_docs.embd"
-      rm "$out/bin/embd_res/klite.embd"
-    ''}
+    (lib.optionalString (!koboldLiteSupport) ''
+      rm "$installDir/embd_res/kcpp_docs.embd"
+      rm "$installDir/embd_res/klite.embd"
+    '')
 
-    runHook postInstall
-  '';
+    ''
+      runHook postInstall
+    ''
+  ];
 
   postFixup = ''
-    wrapPythonProgramsIn "$out/bin" "''${pythonPath[*]}"
-    makeWrapper "$out/bin/koboldcpp.unwrapped" "$out/bin/koboldcpp" \
-      ${lib.escapeShellArgs makeWrapperArgs}
+    wrapPythonProgramsIn "$out/libexec/koboldcpp" "''${pythonPath[*]}"
+    ln -s ../libexec/koboldcpp/koboldcpp "$out/bin/koboldcpp"
   '';
 
   requiredSystemFeatures = lib.optionals rocmSupport [ "big-parallel" ];
@@ -264,8 +331,13 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       _4evy
     ];
-    platforms = if metalSupport then lib.platforms.darwin else lib.platforms.unix;
-    badPlatforms = lib.optionals (cublasSupport || rocmSupport) lib.platforms.darwin;
+    platforms =
+      if cublasSupport || rocmSupport then
+        lib.platforms.linux
+      else if metalSupport then
+        lib.platforms.darwin
+      else
+        lib.platforms.unix;
     broken = metalSupport && !effectiveStdenv.hostPlatform.isDarwin;
   };
 })
