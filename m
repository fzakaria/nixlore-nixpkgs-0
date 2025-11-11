From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qdl: 0-unstable-2025-07-07 -> 2.2
Date: Tue, 11 Nov 2025 07:07:22 +0000
Message-ID: <460586.patch.458170e1e393@nixpkgs.nixlore.dev>
In-Reply-To: <460586@nixpkgs.nixlore.dev>
References: <460586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460586/commits/458170e1e393b5fdba5f4587c2c0d79f6d084f6a
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to a stable tag that was recently released.
---
 pkgs/by-name/qd/qdl/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index 0297ef7dbf3b..3788ff382b49 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -1,23 +1,23 @@
 {
+
   lib,
   stdenv,
   fetchFromGitHub,
   pkg-config,
   libxml2,
-  systemd,
   libusb1,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qdl";
-  version = "0-unstable-2025-07-07";
+  version = "2.2";
 
   src = fetchFromGitHub {
     owner = "linux-msm";
     repo = "qdl";
-    rev = "cd3272350328185b1d4f7de08fdecf38f8fd31be";
-    hash = "sha256-Q4XcnBfr4wk2Kt0iLwF8niYoofg1YuXUehkg3G/gNOo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aC5c22gSrQ6EKEZ0vNdfBQF+ZKRN3jrgTB1KUXGLEPA=";
   };
 
   postPatch = ''
@@ -35,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
     "prefix=${placeholder "out"}"
   ];
 
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/linux-msm/qdl";
     description = "Tool for flashing images to Qualcomm devices";
@@ -46,6 +50,4 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     mainProgram = "qdl";
   };
-
-  passthru.updateScript = unstableGitUpdater { };
 })
