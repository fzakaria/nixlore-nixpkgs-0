From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unar: migrate to by-name
Date: Sun, 01 Feb 2026 20:35:30 +0000
Message-ID: <486023.patch.2f8d92273a06@nixpkgs.nixlore.dev>
In-Reply-To: <486023@nixpkgs.nixlore.dev>
References: <486023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486023/commits/2f8d92273a0609be537831c919275658f468aaa0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unar/package.nix      | 117 ++++++++++++++++++++++++++
 pkgs/tools/archivers/unar/default.nix | 117 --------------------------
 pkgs/top-level/all-packages.nix       |   4 -
 3 files changed, 117 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/by-name/un/unar/package.nix
 delete mode 100644 pkgs/tools/archivers/unar/default.nix

diff --git a/pkgs/by-name/un/unar/package.nix b/pkgs/by-name/un/unar/package.nix
new file mode 100644
index 000000000000..0094dbcabb65
--- /dev/null
+++ b/pkgs/by-name/un/unar/package.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  gnustep-base,
+  bzip2,
+  zlib,
+  icu,
+  openssl,
+  wavpack,
+  xcbuildHook,
+}:
+
+clangStdenv.mkDerivation rec {
+  pname = "unar";
+  version = "1.10.8";
+
+  srcs = [
+    (fetchFromGitHub rec {
+      owner = "MacPaw";
+      repo = "XADMaster";
+      name = repo;
+      rev = "v${version}";
+      hash = "sha256-dmIyxpa3pq4ls4Grp0gy/6ZjcaA7rmobMn4h1inVgns=";
+    })
+    (fetchFromGitHub {
+      owner = "MacPaw";
+      repo = "universal-detector";
+      name = "UniversalDetector";
+      rev = "1.1";
+      hash = "sha256-6X1HtXhRuRwBOq5TAtL1I/vBBZokZOXIQ+oaRFigtv8=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace unar.m lsar.m \
+      --replace-fail "v1.10.7" "v${version}"
+  ''
+  + (
+    if clangStdenv.hostPlatform.isDarwin then
+      ''
+        substituteInPlace "./XADMaster.xcodeproj/project.pbxproj" \
+          --replace "libstdc++.6.dylib" "libc++.1.dylib"
+      ''
+    else
+      ''
+        for f in Makefile.linux ../UniversalDetector/Makefile.linux ; do
+          substituteInPlace $f \
+            --replace "= gcc" "=${clangStdenv.cc.targetPrefix}cc" \
+            --replace "= g++" "=${clangStdenv.cc.targetPrefix}c++" \
+            --replace "-DGNU_RUNTIME=1" "" \
+            --replace "-fgnu-runtime" "-fobjc-runtime=gnustep-2.0"
+        done
+
+        # we need to build inside this directory as well, so we have to make it writeable
+        chmod +w ../UniversalDetector -R
+      ''
+  );
+
+  buildInputs = [
+    bzip2
+    icu
+    openssl
+    wavpack
+    zlib
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isLinux [ gnustep-base ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [ xcbuildHook ];
+
+  xcbuildFlags = lib.optionals clangStdenv.hostPlatform.isDarwin [
+    "-target unar"
+    "-target lsar"
+    "-configuration Release"
+    "MACOSX_DEPLOYMENT_TARGET=${clangStdenv.hostPlatform.darwinMinVersion}"
+  ];
+
+  makefile = lib.optionalString (!clangStdenv.hostPlatform.isDarwin) "Makefile.linux";
+
+  enableParallelBuilding = true;
+
+  dontConfigure = true;
+
+  sourceRoot = "XADMaster";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 -t $out/bin ${lib.optionalString clangStdenv.hostPlatform.isDarwin "Products/Release/"}{lsar,unar}
+    for f in lsar unar; do
+      installManPage ./Extra/$f.?
+      installShellCompletion --bash --name $f ./Extra/$f.bash_completion
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://theunarchiver.com";
+    description = "Archive unpacker program";
+    longDescription = ''
+      The Unarchiver is an archive unpacker program with support for the popular
+      zip, RAR, 7z, tar, gzip, bzip2, LZMA, XZ, CAB, MSI, NSIS, EXE, ISO, BIN,
+      and split file formats, as well as the old Stuffit, Stuffit X, DiskDouble,
+      Compact Pro, Packit, cpio, compress (.Z), ARJ, ARC, PAK, ACE, ZOO, LZH,
+      ADF, DMS, LZX, PowerPacker, LBR, Squeeze, Crunch, and other old formats.
+    '';
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ peterhoeg ];
+    mainProgram = "unar";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/archivers/unar/default.nix b/pkgs/tools/archivers/unar/default.nix
deleted file mode 100644
index 43806054954d..000000000000
--- a/pkgs/tools/archivers/unar/default.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  installShellFiles,
-  gnustep-base,
-  bzip2,
-  zlib,
-  icu,
-  openssl,
-  wavpack,
-  xcbuildHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "unar";
-  version = "1.10.8";
-
-  srcs = [
-    (fetchFromGitHub rec {
-      owner = "MacPaw";
-      repo = "XADMaster";
-      name = repo;
-      rev = "v${version}";
-      hash = "sha256-dmIyxpa3pq4ls4Grp0gy/6ZjcaA7rmobMn4h1inVgns=";
-    })
-    (fetchFromGitHub {
-      owner = "MacPaw";
-      repo = "universal-detector";
-      name = "UniversalDetector";
-      rev = "1.1";
-      hash = "sha256-6X1HtXhRuRwBOq5TAtL1I/vBBZokZOXIQ+oaRFigtv8=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace unar.m lsar.m \
-      --replace-fail "v1.10.7" "v${version}"
-  ''
-  + (
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        substituteInPlace "./XADMaster.xcodeproj/project.pbxproj" \
-          --replace "libstdc++.6.dylib" "libc++.1.dylib"
-      ''
-    else
-      ''
-        for f in Makefile.linux ../UniversalDetector/Makefile.linux ; do
-          substituteInPlace $f \
-            --replace "= gcc" "=${stdenv.cc.targetPrefix}cc" \
-            --replace "= g++" "=${stdenv.cc.targetPrefix}c++" \
-            --replace "-DGNU_RUNTIME=1" "" \
-            --replace "-fgnu-runtime" "-fobjc-runtime=gnustep-2.0"
-        done
-
-        # we need to build inside this directory as well, so we have to make it writeable
-        chmod +w ../UniversalDetector -R
-      ''
-  );
-
-  buildInputs = [
-    bzip2
-    icu
-    openssl
-    wavpack
-    zlib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ gnustep-base ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuildHook ];
-
-  xcbuildFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-target unar"
-    "-target lsar"
-    "-configuration Release"
-    "MACOSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"
-  ];
-
-  makefile = lib.optionalString (!stdenv.hostPlatform.isDarwin) "Makefile.linux";
-
-  enableParallelBuilding = true;
-
-  dontConfigure = true;
-
-  sourceRoot = "XADMaster";
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 -t $out/bin ${lib.optionalString stdenv.hostPlatform.isDarwin "Products/Release/"}{lsar,unar}
-    for f in lsar unar; do
-      installManPage ./Extra/$f.?
-      installShellCompletion --bash --name $f ./Extra/$f.bash_completion
-    done
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://theunarchiver.com";
-    description = "Archive unpacker program";
-    longDescription = ''
-      The Unarchiver is an archive unpacker program with support for the popular
-      zip, RAR, 7z, tar, gzip, bzip2, LZMA, XZ, CAB, MSI, NSIS, EXE, ISO, BIN,
-      and split file formats, as well as the old Stuffit, Stuffit X, DiskDouble,
-      Compact Pro, Packit, cpio, compress (.Z), ARJ, ARC, PAK, ACE, ZOO, LZH,
-      ADF, DMS, LZX, PowerPacker, LBR, Squeeze, Crunch, and other old formats.
-    '';
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-    mainProgram = "unar";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0acf541c941a..4a8b3189c961 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3775,10 +3775,6 @@ with pkgs;
     inherit (chickenPackages_4) eggDerivation fetchegg;
   };
 
-  unar = callPackage ../tools/archivers/unar {
-    stdenv = clangStdenv;
-  };
-
   unzipNLS = lowPrio (unzip.override { enableNLS = true; });
 
   inherit (callPackages ../servers/varnish { })
