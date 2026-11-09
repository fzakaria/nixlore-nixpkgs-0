From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: add zlib runtime dependency
Date: Mon, 09 Nov 2026 11:57:58 +0000
Message-ID: <585411.patch.3766edb8ea6d@nixpkgs.nixlore.dev>
In-Reply-To: <585411@nixpkgs.nixlore.dev>
References: <585411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585411/commits/3766edb8ea6da1edd0244996b8eb87583c858085
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/linux.nix   | 5 +++++
 pkgs/by-name/lo/localsend/package.nix | 4 ++++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index be060d40ddee..bcd14e8756f3 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -17,6 +17,9 @@
   # buildInputs
   libayatana-appindicator,
 
+  # runtimeDependencies
+  zlib,
+
   # passthru
   nixosTests,
 }:
@@ -51,6 +54,8 @@ flutter341.buildFlutterApplication (finalAttrs: {
 
   buildInputs = [ libayatana-appindicator ];
 
+  runtimeDependencies = [ zlib ];
+
   customSourceBuilders.rust_lib_localsend_app =
     { version, src, ... }:
     stdenvNoCC.mkDerivation (finalAttrs': {
diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 2808254b3308..688eee01046b 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -16,6 +16,9 @@
   # buildInputs
   libayatana-appindicator,
 
+  # runtimeDependencies
+  zlib,
+
   # passthru
   nixosTests,
 }:
@@ -71,6 +74,7 @@ else
       makeDesktopItem
 
       libayatana-appindicator
+      zlib
 
       nixosTests
       ;
