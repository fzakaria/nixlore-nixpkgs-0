From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lean4: add additional kernels
Date: Fri, 27 Nov 2026 10:24:56 +0000
Message-ID: <594052.patch.782eb94f144c@nixpkgs.nixlore.dev>
In-Reply-To: <594052@nixpkgs.nixlore.dev>
References: <594052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594052/commits/782eb94f144c13cefe9860258f9ca38ceeaf952f
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean4/package.nix             | 16 +++++++++
 .../lean-modules/lean4/default.nix            | 34 ++++++++++++++++++-
 2 files changed, 49 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index 8eeaa1eb0111..adc6a4f4dc02 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -8,6 +8,10 @@
   gmp,
   cadical,
   leangz,
+  lean4lean,
+  nanoda-lib,
+  con-leche,
+  con-ron,
   makeWrapper,
   openssl,
   pkg-config,
@@ -44,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
         stage0/src/CMakeLists.txt \
         stage0/src/runtime/CMakeLists.txt \
         --replace-fail '${pattern}' '${finalAttrs.mimalloc-src}'
+
+      substituteInPlace src/stdlib.make.in \
+        --replace-fail '/usr/bin/env bash' "$(command -v bash)"
     ''
     # Remove tests that fails in sandbox.
     # It expects `sourceRoot` to be a git repository.
@@ -73,7 +80,16 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ];
 
+  postBuild = ''
+    make -C stage1 leanchecker-paranoid -j$NIX_BUILD_CORES
+  '';
+
   postInstall = ''
+    install -m755 "${lib.getExe lean4lean}" -t "$out/bin/"
+    install -m755 "${lib.getExe nanoda-lib}" -t "$out/bin/"
+    install -m755 "${lib.getExe con-leche}" -t "$out/bin/"
+    install -m755 "${lib.getExe con-ron}" -t "$out/bin/"
+
     wrapProgram $out/bin/lean \
       --prefix PATH : ${cadical'}/bin
   '';
diff --git a/pkgs/development/lean-modules/lean4/default.nix b/pkgs/development/lean-modules/lean4/default.nix
index 5510f0b00cbe..7c4e2675aebe 100644
--- a/pkgs/development/lean-modules/lean4/default.nix
+++ b/pkgs/development/lean-modules/lean4/default.nix
@@ -12,6 +12,11 @@
   cadical,
   cadical' ? cadical.override { version = "2.1.3"; },
   leangz,
+  leanPackages,
+  lean4lean,
+  nanoda-lib,
+  con-leche,
+  con-ron,
   openssl,
   pkg-config,
   libuv,
@@ -59,6 +64,9 @@ let
           --replace-fail \
             'let upToDate := (← olean.pathExists) ∧' \
             'let upToDate := cfg.pkgDir.toString.startsWith "/nix/store/" ∨ (← olean.pathExists) ∧'
+
+        substituteInPlace src/stdlib.make.in \
+          --replace-fail '/usr/bin/env bash' "$(command -v bash)"
       '';
 
     preConfigure = ''
@@ -94,6 +102,10 @@ let
       "-DFETCHCONTENT_SOURCE_DIR_MIMALLOC=${finalAttrs.mimalloc-src}"
     ];
 
+    postBuild = ''
+      make -C stage1 leanchecker-paranoid -j$NIX_BUILD_CORES
+    '';
+
     passthru.tests = {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
@@ -156,5 +168,25 @@ let
         };
     };
   };
+
+  buildLakePackage = leanPackages.buildLakePackage.override { lean4 = wrapped; };
+  leanPackages' = leanPackages // {
+    inherit buildLakePackage;
+  };
+  batteries = leanPackages.batteries.override { inherit buildLakePackage; };
+  lean4export = leanPackages.lean4export.override { inherit buildLakePackage; };
+  lean4lean' = lean4lean.override {
+    leanPackages = leanPackages' // {
+      inherit batteries lean4export;
+    };
+  };
+  con-leche' = con-leche.override { leanPackages = leanPackages'; };
 in
-wrapped
+wrapped.overrideAttrs (previousAttrs: {
+  buildCommand = previousAttrs.buildCommand + ''
+    install -m755 "${lib.getExe lean4lean'}" -t "$out/bin/"
+    install -m755 "${lib.getExe nanoda-lib}" -t "$out/bin/"
+    install -m755 "${lib.getExe con-leche'}" -t "$out/bin/"
+    install -m755 "${lib.getExe con-ron}" -t "$out/bin/"
+  '';
+})
