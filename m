From: "Austin Butler" <austin@butler.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] john: fix 7z2john script
Date: Mon, 17 Aug 2026 03:17:28 +0000
Message-ID: <553511.patch.c7027188130c@nixpkgs.nixlore.dev>
In-Reply-To: <553511@nixpkgs.nixlore.dev>
References: <553511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553511/commits/c7027188130cd06ca0406c46bafb27138f58a9ee
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode using OpenAI gpt-5.6-sol
---
 pkgs/by-name/jo/john/package.nix | 86 ++++++++++++++++++++------------
 1 file changed, 54 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix
index 0a95f2b97525..458b2ff1c8ca 100644
--- a/pkgs/by-name/jo/john/package.nix
+++ b/pkgs/by-name/jo/john/package.nix
@@ -22,6 +22,7 @@
   enableUnfree ? false,
   replaceVars,
   makeWrapper,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation {
@@ -36,37 +37,18 @@ stdenv.mkDerivation {
   };
 
   patches = lib.optionals withOpenCL [
+    # Load OpenCL from the Nix store instead of searching system library paths
     (replaceVars ./opencl.patch {
       ocl_icd = ocl-icd;
     })
   ];
 
-  postPatch = ''
-    sed -ri -e '
-      s!^(#define\s+CFG_[A-Z]+_NAME\s+).*/!\1"'"$out"'/etc/john/!
-      /^#define\s+JOHN_SYSTEMWIDE/s!/usr!'"$out"'!
-    ' src/params.h
-    sed -ri -e '/^\.include/ {
-      s!\$JOHN!'"$out"'/etc/john!
-      s!^(\.include\s*)<([^./]+\.conf)>!\1"'"$out"'/etc/john/\2"!
-    }' run/*.conf
-  '';
-
-  preConfigure = ''
-    cd src
-    # Makefile.in depends on AS and LD being set to CC, which is set by default in configure.ac.
-    # This ensures we override the environment variables set in cc-wrapper/setup-hook.sh
-    export AS=$CC
-    export LD=$CC
-  ''
-  + lib.optionalString withOpenCL ''
-    python ./opencl_generate_dynamic_loader.py  # Update opencl_dynamic_loader.c
-  '';
-  configureFlags = [
-    "--disable-native-tests"
-    "--with-systemwide"
-  ]
-  ++ lib.optionals (!enableUnfree) [ "--without-unrar" ];
+  nativeBuildInputs = [
+    gcc
+    python3Packages.wrapPython
+    perl
+    makeWrapper
+  ];
 
   buildInputs = [
     openssl
@@ -77,17 +59,12 @@ stdenv.mkDerivation {
     zlib
     libpcap
     re2
+    perl
   ]
   ++ lib.optionals withOpenCL [
     opencl-headers
     ocl-icd
   ];
-  nativeBuildInputs = [
-    gcc
-    python3Packages.wrapPython
-    perl
-    makeWrapper
-  ];
   propagatedBuildInputs =
     # For pcap2john.py
     (with python3Packages; [
@@ -111,8 +88,40 @@ stdenv.mkDerivation {
     ]);
   # TODO: Get dependencies for radius2john.pl and lion2john-alt.pl
 
+  nativeInstallCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  configureFlags = [
+    "--disable-native-tests"
+    "--with-systemwide"
+  ]
+  ++ lib.optionals (!enableUnfree) [ "--without-unrar" ];
+
   enableParallelBuilding = true;
 
+  doInstallCheck = true;
+
+  postPatch = ''
+    sed -ri -e '
+      s!^(#define\s+CFG_[A-Z]+_NAME\s+).*/!\1"'"$out"'/etc/john/!
+      /^#define\s+JOHN_SYSTEMWIDE/s!/usr!'"$out"'!
+    ' src/params.h
+    sed -ri -e '/^\.include/ {
+      s!\$JOHN!'"$out"'/etc/john!
+      s!^(\.include\s*)<([^./]+\.conf)>!\1"'"$out"'/etc/john/\2"!
+    }' run/*.conf
+  '';
+
+  preConfigure = ''
+    cd src
+    # Makefile.in depends on AS and LD being set to CC, which is set by default in configure.ac.
+    # This ensures we override the environment variables set in cc-wrapper/setup-hook.sh
+    export AS=$CC
+    export LD=$CC
+  ''
+  + lib.optionalString withOpenCL ''
+    python ./opencl_generate_dynamic_loader.py  # Update opencl_dynamic_loader.c
+  '';
+
   postInstall = ''
     mkdir -p "$out/bin" "$out/etc/john" "$out/share/john" "$out/share/doc/john" "$out/share/john/rules" "$out/share/john/opencl" "$out/${perlPackages.perl.libPrefix}"
     find -L ../run -mindepth 1 -maxdepth 1 -type f -executable \
@@ -133,6 +142,19 @@ stdenv.mkDerivation {
     done
   '';
 
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out/bin/john" --help | grep "John the Ripper"
+
+    # The script has no help option, and passing no arguments exits with an
+    # error after printing usage. Reaching this output ensures it can import
+    # `Compress::Raw::Lzma`.
+    { "$out/bin/7z2john.pl" || true; } 2>&1 | grep "Usage:"
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = unstableGitUpdater {
     tagFormat = "[0-9].*";
   };
