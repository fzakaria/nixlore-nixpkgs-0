From: "Antonio" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] hayabusa-sec: 3.3.0-unstable-2025-07-17 -> 3.7.0-unstable-2025-12-02
Date: Fri, 12 Dec 2025 22:23:07 +0000
Message-ID: <470269.patch.90b4c5c4af45@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/90b4c5c4af45cd7b0d00cd5a276379e3d848d822
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37bc2522ec8c7ddc42584cddbbb7d98a3338c138)
---
 pkgs/by-name/ha/hayabusa-sec/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
index 8dc4adb95493..bc563871de4c 100644
--- a/pkgs/by-name/ha/hayabusa-sec/package.nix
+++ b/pkgs/by-name/ha/hayabusa-sec/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  makeWrapper,
+  unstableGitUpdater,
   pkg-config,
   openssl,
   rust-jemalloc-sys,
@@ -9,20 +11,21 @@
 
 rustPlatform.buildRustPackage {
   pname = "hayabusa-sec";
-  version = "3.3.0-unstable-2025-07-17";
+  version = "3.7.0-unstable-2025-12-02";
 
   src = fetchFromGitHub {
     owner = "Yamato-Security";
     repo = "hayabusa";
-    rev = "feaa165b4c0af34919ad26f634cb684e23172359";
-    hash = "sha256-h08InhNVW33IjPA228gv6Enlg6EKmj0yHb/UvJ/f7uw=";
+    rev = "1c4f332b446f20af154257b2e9b581f7bcb4b1a2";
+    hash = "sha256-JWb54yudfB6pOMZca8sFeoRqNA7M//xJ3IBKfIcGBnM=";
     # Include the hayabusa-rules
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-wcH1Ron5Zx2ypWyaW0z7L9rCanAcosvpPQnP60qbvWQ=";
+  cargoHash = "sha256-JIHkFokaZ+nt1hW+gRxFrb1DVZcm4jsZKT12gx/BRCA=";
 
   nativeBuildInputs = [
+    makeWrapper
     pkg-config
   ];
 
@@ -39,6 +42,15 @@ rustPlatform.buildRustPackage {
   # > error: unexpected argument '--skip' found
   doCheck = false;
 
+  postInstall = ''
+    mkdir -p $out/share/hayabusa-sec
+    cp -r rules $out/share/hayabusa-sec/
+    mv $out/bin/hayabusa $out/share/hayabusa-sec/
+    makeWrapper $out/share/hayabusa-sec/hayabusa $out/bin/hayabusa
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Sigma-based threat hunting and fast forensics timeline generator for Windows event logs";
     homepage = "https://github.com/Yamato-Security/hayabusa";
