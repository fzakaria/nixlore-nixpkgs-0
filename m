From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kati: init rkati
Date: Wed, 21 Oct 2026 04:47:35 +0000
Message-ID: <576685.patch.98db077e5386@nixpkgs.nixlore.dev>
In-Reply-To: <576685@nixpkgs.nixlore.dev>
References: <576685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576685/commits/98db077e538686dbd978b26f127635c27c02bd58
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted by chatgpt

rkati is a rust port of ckati--both are in the same repo.
---
 pkgs/by-name/ka/kati/package.nix | 51 ++++++++++++++++++++++++--------
 1 file changed, 38 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ka/kati/package.nix b/pkgs/by-name/ka/kati/package.nix
index 3023682f09a6..fd5f33d0143a 100644
--- a/pkgs/by-name/ka/kati/package.nix
+++ b/pkgs/by-name/ka/kati/package.nix
@@ -3,11 +3,10 @@
   stdenv,
   fetchFromGitHub,
   replaceVars,
+  symlinkJoin,
+  rustPlatform,
 }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kati-unstable";
-  version = "0-unstable-2026-09-18";
+let
 
   src = fetchFromGitHub {
     owner = "google";
@@ -16,15 +15,41 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-VStvrYUQIBqv9TTbMOzCJYye8BrlIcRz1pmglVAabl4=";
   };
 
-  patches = [
-    (replaceVars ./version.patch {
-      version = finalAttrs.src.rev;
-    })
-  ];
+  version = "0-unstable-2026-09-18";
+
+  rkati = rustPlatform.buildRustPackage {
+    pname = "rkati";
+    inherit src version;
+
+    cargoHash = "sha256-FqfxF2TmjCA1A8xAmI1/ctpECci69ykPaLS6VvxM6Sc=";
+  };
+
+  ckati = stdenv.mkDerivation (finalAttrs: {
+    # pname = "kati-unstable";
+    pname = "ckati";
 
-  installPhase = ''
-    install -D ckati $out/bin/ckati
-  '';
+    inherit src version;
+
+    patches = [
+      (replaceVars ./version.patch {
+        version = finalAttrs.src.rev;
+      })
+    ];
+
+    installPhase = ''
+      install -Dm755 ckati $out/bin/ckati
+    '';
+  });
+
+in
+
+symlinkJoin {
+  name = "kati-unstable-${version}";
+
+  paths = [
+    ckati
+    rkati
+  ];
 
   meta = {
     description = "Experimental GNU make clone";
@@ -37,4 +62,4 @@ stdenv.mkDerivation (finalAttrs: {
       evanwporter
     ];
   };
-})
+}
