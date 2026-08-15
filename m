From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octavePackages.datatypes: Add inputs for passthru tests
Date: Sat, 15 Aug 2026 18:53:24 +0000
Message-ID: <553064.patch.61c657e9553a@nixpkgs.nixlore.dev>
In-Reply-To: <553064@nixpkgs.nixlore.dev>
References: <553064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553064/commits/61c657e9553a91d6cc0f80150918c11d54372325
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/datatypes/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/octave-modules/datatypes/default.nix b/pkgs/development/octave-modules/datatypes/default.nix
index cab09eb45a8a..5ff3bd3dbcb2 100644
--- a/pkgs/development/octave-modules/datatypes/default.nix
+++ b/pkgs/development/octave-modules/datatypes/default.nix
@@ -2,6 +2,9 @@
   buildOctavePackage,
   lib,
   fetchFromGitHub,
+  zip,
+  unzip,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 
@@ -16,6 +19,12 @@ buildOctavePackage rec {
     sha256 = "sha256-8gOBjU9YJbS90iR/dgUzg5DHdb3x5PmEqmaDUbRZAyM=";
   };
 
+  nativeOctavePkgTestInputs = [
+    zip
+    unzip
+    writableTmpDirAsHomeHook
+  ];
+
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
 
   meta = {
