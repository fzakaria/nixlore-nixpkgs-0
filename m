From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cronet-go: init at 148.0.7778.96-1-unstable-2026-07-12
Date: Sun, 02 Aug 2026 15:46:26 +0000
Message-ID: <548461.patch.3ec41a21fdb3@nixpkgs.nixlore.dev>
In-Reply-To: <548461@nixpkgs.nixlore.dev>
References: <548461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548461/commits/3ec41a21fdb3e231bbd2204cbd6c443d9ab7fff1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 726b971e891919d3c8788ec84fd9abeb94c79477)
---
 pkgs/by-name/cr/cronet-go/build-naive.patch |  51 ++++++++++
 pkgs/by-name/cr/cronet-go/cflags.patch      |  40 ++++++++
 pkgs/by-name/cr/cronet-go/libresolv.patch   |  11 +++
 pkgs/by-name/cr/cronet-go/package.nix       | 101 ++++++++++++++++++++
 4 files changed, 203 insertions(+)
 create mode 100644 pkgs/by-name/cr/cronet-go/build-naive.patch
 create mode 100644 pkgs/by-name/cr/cronet-go/cflags.patch
 create mode 100644 pkgs/by-name/cr/cronet-go/libresolv.patch
 create mode 100644 pkgs/by-name/cr/cronet-go/package.nix

diff --git a/pkgs/by-name/cr/cronet-go/build-naive.patch b/pkgs/by-name/cr/cronet-go/build-naive.patch
new file mode 100644
index 000000000000..0de12a17befe
--- /dev/null
+++ b/pkgs/by-name/cr/cronet-go/build-naive.patch
@@ -0,0 +1,51 @@
+--- a/cmd/build-naive/cmd_build.go
++++ b/cmd/build-naive/cmd_build.go
+@@ -211,7 +211,7 @@ func runGetClang(t Target) {
+ }
+ 
+ func buildTarget(t Target) {
+-	runGetClang(t)
++	// runGetClang(t)
+ 
+ 	outputDirectory := getOutputDirectory(t)
+ 
+@@ -244,16 +244,15 @@ func buildTarget(t Target) {
+ 		"optimize_for_size=true",
+ 		fmt.Sprintf("target_os=\"%s\"", t.OS),
+ 		fmt.Sprintf("target_cpu=\"%s\"", t.CPU),
++		"clang_base_path=\"@clang_base_path@\"",
++		"clang_use_chrome_plugins=false",
+ 	}
+ 
+ 	switch t.OS {
+ 	case "mac":
+ 		args = append(args, "use_sysroot=false")
+ 	case "linux":
+-		// Sysroot is handled by get-clang.sh, use the naiveproxy path
+-		sysrootPath := getSysrootPath(t)
+-		sysrootDirectory := strings.TrimPrefix(sysrootPath, srcRoot+string(filepath.Separator))
+-		args = append(args, "use_sysroot=true", fmt.Sprintf("target_sysroot=\"//%s\"", sysrootDirectory))
++		args = append(args, "use_sysroot=false")
+ 		if t.CPU == "x64" {
+ 			args = append(args, "use_cfi_icall=false", "is_cfi=false")
+ 		}
+@@ -316,7 +315,7 @@ func buildTarget(t Target) {
+ 
+ 	gnArgs := strings.Join(args, " ")
+ 
+-	gnPath := filepath.Join(srcRoot, "gn", "out", "gn")
++	gnPath := "@gn@"
+ 	if runtime.GOOS == "windows" {
+ 		gnPath += ".exe"
+ 	}
+--- a/cmd/build-naive/cmd_package.go
++++ b/cmd/build-naive/cmd_package.go
+@@ -386,7 +386,7 @@ const Version = "%s"
+ 		// This allows the package to compile in purego mode (user must provide .so/.dylib)
+ 		generatePuregoStubFile(targetDirectory, packageName, chromiumVersion)
+ 
+-		runCommand(targetDirectory, "go", "mod", "tidy")
++		// runCommand(targetDirectory, "go", "mod", "tidy")
+ 
+ 		log.Printf("Generated submodule lib/%s", directoryName)
+ 	}
diff --git a/pkgs/by-name/cr/cronet-go/cflags.patch b/pkgs/by-name/cr/cronet-go/cflags.patch
new file mode 100644
index 000000000000..d7f0ba76ed5b
--- /dev/null
+++ b/pkgs/by-name/cr/cronet-go/cflags.patch
@@ -0,0 +1,40 @@
+--- a/naiveproxy/src/build/config/compiler/BUILD.gn
++++ b/naiveproxy/src/build/config/compiler/BUILD.gn
+@@ -631,9 +631,9 @@
+     # The performance improvement does not seem worth the risk. See
+     # https://crbug.com/484082200 for background and https://crrev.com/c/7593035
+     # for discussion.
+-    if (!is_wasm && !is_apple) {
+-      cflags += [ "-fno-lifetime-dse" ]
+-    }
++    # if (!is_wasm && !is_apple) {
++    #   cflags += [ "-fno-lifetime-dse" ]
++    # }
+ 
+     # TODO(hans): Remove this once Clang generates better optimized debug info
+     # by default. https://crbug.com/765793
+@@ -1950,13 +1950,13 @@
+       # sanitizer) is enabled, they then do expensive debug like operations. We
+       # want to suppress this behaviour since we want to keep performance costs
+       # as low as possible while having these checks.
+-      "-fsanitize-ignore-for-ubsan-feature=array-bounds",
++      # "-fsanitize-ignore-for-ubsan-feature=array-bounds",
+ 
+       # Because we've enabled array-bounds sanitizing we also want to suppress
+       # the related warning about "unsafe-buffer-usage-in-static-sized-array",
+       # since we know that the array bounds sanitizing will catch any out-of-
+       # bounds accesses.
+-      "-Wno-unsafe-buffer-usage-in-static-sized-array",
++      # "-Wno-unsafe-buffer-usage-in-static-sized-array",
+     ]
+   }
+ }
+@@ -1974,7 +1974,7 @@
+       # sanitizer) is enabled, they then do expensive debug like operations. We
+       # want to suppress this behaviour since we want to keep performance costs
+       # as low as possible while having these checks.
+-      "-fsanitize-ignore-for-ubsan-feature=return",
++      # "-fsanitize-ignore-for-ubsan-feature=return",
+     ]
+   }
+ }
diff --git a/pkgs/by-name/cr/cronet-go/libresolv.patch b/pkgs/by-name/cr/cronet-go/libresolv.patch
new file mode 100644
index 000000000000..2ecab176f017
--- /dev/null
+++ b/pkgs/by-name/cr/cronet-go/libresolv.patch
@@ -0,0 +1,11 @@
+--- a/naiveproxy/src/build/config/mac/BUILD.gn
++++ b/naiveproxy/src/build/config/mac/BUILD.gn
+@@ -14,7 +14,7 @@ import("//build/toolchain/siso.gni")
+ # is applied to all targets. It is here to separate out the logic.
+ config("compiler") {
+   # These flags are shared between the C compiler and linker.
+-  common_mac_flags = []
++  common_mac_flags = [ "-I@libresolv@/include" ]
+ 
+   # CPU architecture.
+   _archs_mapping_os = archs_mapping[current_os]
diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
new file mode 100644
index 000000000000..ffdbf1e7b9eb
--- /dev/null
+++ b/pkgs/by-name/cr/cronet-go/package.nix
@@ -0,0 +1,101 @@
+{
+  apple-sdk_15,
+  buildGoModule,
+  buildPackages,
+  darwin,
+  fetchFromGitHub,
+  gn,
+  lib,
+  ninja,
+  python3,
+  replaceVars,
+  stdenvNoCC,
+  symlinkJoin,
+  xcbuild,
+}:
+let
+  llvmCcAndBintools = symlinkJoin {
+    name = "llvmCcAndBintools";
+    paths = [
+      buildPackages.rustc.llvmPackages.llvm
+      buildPackages.rustc.llvmPackages.stdenv.cc
+    ];
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cronet-go";
+  version = "148.0.7778.96-1-unstable-2026-07-12";
+
+  # nixpkgs-update: no auto update
+  src = fetchFromGitHub {
+    owner = "SagerNet";
+    repo = "cronet-go";
+    rev = "617d38f41f935b46a68f550d9add2e38abb3f168";
+    fetchSubmodules = true;
+    hash = "sha256-UK7mv0TuhJX4y64DhH49t5mgZFGhMx4Viy/chulKD4s=";
+  };
+
+  patches = [
+    ./cflags.patch
+  ]
+  ++ lib.optional stdenvNoCC.hostPlatform.isDarwin (
+    replaceVars ./libresolv.patch {
+      libresolv = lib.getInclude darwin.libresolv;
+    }
+  );
+
+  nativeBuildInputs = [
+    buildPackages.rustc.llvmPackages.bintools
+    ninja
+    python3
+  ]
+  ++ lib.optional stdenvNoCC.hostPlatform.isDarwin xcbuild;
+
+  buildInputs = lib.optional stdenvNoCC.hostPlatform.isDarwin apple-sdk_15;
+
+  buildPhase = ''
+    runHook preBuild
+
+    ${lib.getExe finalAttrs.passthru.build-naive} build
+    ${lib.getExe finalAttrs.passthru.build-naive} package --local
+    ${lib.getExe finalAttrs.passthru.build-naive} package
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r lib include include_cgo.go $out/
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    build-naive = buildGoModule {
+      pname = finalAttrs.pname + "-build-naive";
+      inherit (finalAttrs) version src;
+      vendorHash = "sha256-pyeE+JPuRQEjNzrF+o9jslBcBM1vruuL+I/DCIa2BG0=";
+      patches = [
+        (replaceVars ./build-naive.patch {
+          gn = lib.getExe gn;
+          clang_base_path = llvmCcAndBintools;
+        })
+      ];
+      subPackages = [ "cmd/build-naive" ];
+      meta.mainProgram = "build-naive";
+    };
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Go bindings for naiveproxy";
+    homepage = "https://github.com/SagerNet/cronet-go";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ prince213 ];
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+  };
+})
