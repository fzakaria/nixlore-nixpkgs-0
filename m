From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miracle-wm: 0.5.2-unstable-2025-07-06 -> 0.6.2
Date: Tue, 22 Jul 2025 22:16:08 +0000
Message-ID: <427580.patch.b3a2a07d80c8@nixpkgs.nixlore.dev>
In-Reply-To: <427580@nixpkgs.nixlore.dev>
References: <427580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427580/commits/b3a2a07d80c8a5664db5489900e3f0a6f01ca652
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/by-name/mi/miracle-wm/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
index 446642a285e9..17658f0d3193 100644
--- a/pkgs/by-name/mi/miracle-wm/package.nix
+++ b/pkgs/by-name/mi/miracle-wm/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  unstableGitUpdater,
+  gitUpdater,
   nixosTests,
   boost,
   cmake,
@@ -23,6 +23,7 @@
   nlohmann_json,
   pcre2,
   pkg-config,
+  python3,
   systemd,
   wayland,
   yaml-cpp,
@@ -30,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miracle-wm";
-  version = "0.5.2-unstable-2025-07-06";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "miracle-wm-org";
     repo = "miracle-wm";
-    rev = "859c1e4c97db78872ee799ceb0316c612841ee37";
-    hash = "sha256-1AZLxD/VyBt60ZHXVN/OpKNigN9NdEBJ9svOOVI0JCI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zUqW21gZC7J/E0cld11N6OyclpgKCh4F7m/soBi3N1E=";
   };
 
   postPatch =
@@ -76,6 +77,12 @@ stdenv.mkDerivation (finalAttrs: {
     mir
     nlohmann_json
     pcre2
+    (python3.withPackages (
+      ps: with ps; [
+        dbus-next
+        tenacity
+      ]
+    ))
     wayland
     yaml-cpp
   ];
@@ -109,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = unstableGitUpdater { tagPrefix = "v"; };
+    updateScript = gitUpdater { rev-prefix = "v"; };
     providedSessions = [ "miracle-wm" ];
     tests.vm = nixosTests.miracle-wm;
   };
