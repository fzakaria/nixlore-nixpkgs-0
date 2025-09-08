From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lovely-injector: fix compilation with rustc 1.89.0
Date: Mon, 08 Sep 2025 17:54:02 +0000
Message-ID: <441266.patch.fda4f81cee35@nixpkgs.nixlore.dev>
In-Reply-To: <441266@nixpkgs.nixlore.dev>
References: <441266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441266/commits/fda4f81cee351760f2bc147d328d1eb33c44818f
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lovely-injector/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
index 795b6fd48eeb..cb4330f5b097 100644
--- a/pkgs/by-name/lo/lovely-injector/package.nix
+++ b/pkgs/by-name/lo/lovely-injector/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
   lib,
   versionCheckHook,
@@ -8,10 +9,17 @@
 }:
 let
   version = "0.7.1";
+
+  # retour-rs PR #67 (unmerged) fixes compilation with rustc 1.89.0
+  retourPatch = fetchpatch {
+    url = "https://patch-diff.githubusercontent.com/raw/Hpmason/retour-rs/pull/67.patch";
+    hash = "sha256-zajJdc1ml5UKPi6yOUwW1rPxiTx3VhVig3dh/xSBrc8=";
+  };
 in
 rustPlatform.buildRustPackage {
   pname = "lovely-injector";
   inherit version;
+
   src = fetchFromGitHub {
     owner = "ethangreen-dev";
     repo = "lovely-injector";
@@ -19,6 +27,11 @@ rustPlatform.buildRustPackage {
     hash = "sha256-j03/DOnLFfFYTwGGh+7BalS779jyg+p0UqtcTTyHgv4=";
   };
 
+  # Apply retour patch to the vendored crate
+  postPatch = ''
+    patch -p1 -d "/build/lovely-injector-${version}-vendor/retour-0.4.0-alpha.2" < ${retourPatch}
+  '';
+
   cargoHash = "sha256-hHq26kSKcqEldxUb6bn1laTpKGFplP9/2uogsal8T5A=";
   # no tests
   doCheck = false;
