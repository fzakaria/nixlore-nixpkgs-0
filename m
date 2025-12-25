From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shapelib: fix build with gcc 15
Date: Thu, 25 Dec 2025 05:46:17 +0000
Message-ID: <474015.patch.1c4da65dd66c@nixpkgs.nixlore.dev>
In-Reply-To: <474015@nixpkgs.nixlore.dev>
References: <474015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474015/commits/1c4da65dd66c81d00b0f132399adca9d53c2e204
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shapelib/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/sh/shapelib/package.nix b/pkgs/by-name/sh/shapelib/package.nix
index 6c363af98835..f202f6da2574 100644
--- a/pkgs/by-name/sh/shapelib/package.nix
+++ b/pkgs/by-name/sh/shapelib/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchDebianPatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -13,6 +14,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-S3SjbO2U6ae+pAEVfmZK3cxb4lHn33+I1GdDYdoBLCE=";
   };
 
+  patches = [
+    # Fix build with gcc 15
+    (fetchDebianPatch {
+      inherit pname version;
+      debianRevision = "1";
+      patch = "gcc-15.patch";
+      hash = "sha256-ubd8L2hxSAxTDiOSToVHGLHkpGOap5bnozdVdv9VgCQ=";
+    })
+  ];
+
   doCheck = true;
   preCheck = ''
     patchShebangs tests contrib/tests
