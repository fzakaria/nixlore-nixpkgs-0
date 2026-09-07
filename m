From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity: respect the Darwin deployment target
Date: Mon, 07 Sep 2026 12:26:11 +0000
Message-ID: <560876.patch.ce5befeac5a1@nixpkgs.nixlore.dev>
In-Reply-To: <560876@nixpkgs.nixlore.dev>
References: <560876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560876/commits/ce5befeac5a188bf2b84ca4545708030838c6266
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch the upstream deployment override fix and pass stdenv.hostPlatform.darwinMinVersion explicitly, keeping CMake and linker minimums consistent with the compiler wrapper. Preserve the separate upstream SDK-version rendering workaround.

Upstream: https://github.com/audacity/audacity/pull/12022

Assisted-by: OpenAI Codex / GPT-6-astra
---
 pkgs/by-name/au/audacity/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 9b096104c63d..5e9afe5266f7 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   makeWrapper,
   wrapGAppsHook3,
@@ -72,6 +73,13 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Introduced by https://github.com/Tencent/rapidjson/commit/b1c0c2843fcb2aca9ecc650fc035c57ffc13697c#diff-2f1bcf2729ff7c408adb0c2cc2cfa01602bd5646b05b3e4bc7e46b606035d249R21
     ./rapidjson.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # https://github.com/audacity/audacity/pull/12022
+    (fetchpatch2 {
+      url = "https://github.com/audacity/audacity/commit/255515c2201527960e3175444ef17700f4f48df4.patch";
+      hash = "sha256-V1mjpw/A8rNdGAiEHoT4RDC9dS7ZN1nIhEG878T2xuY=";
+    })
   ];
 
   postPatch = ''
@@ -162,6 +170,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Fix duplicate store paths
     "-DCMAKE_INSTALL_LIBDIR=lib"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" stdenv.hostPlatform.darwinMinVersion)
   ];
 
   # [ 57%] Generating LightThemeAsCeeCode.h...
