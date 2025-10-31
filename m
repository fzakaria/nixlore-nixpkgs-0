From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclone-scheme: fix cross compilation
Date: Fri, 31 Oct 2025 18:13:18 +0000
Message-ID: <457318.patch.1c17a42c5e46@nixpkgs.nixlore.dev>
In-Reply-To: <457318@nixpkgs.nixlore.dev>
References: <457318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457318/commits/1c17a42c5e461ce18fef2f8786117c44cad36afd
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclone-scheme/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclone-scheme/package.nix b/pkgs/by-name/cy/cyclone-scheme/package.nix
index 1b1ac6c176e3..5269685ccf72 100644
--- a/pkgs/by-name/cy/cyclone-scheme/package.nix
+++ b/pkgs/by-name/cy/cyclone-scheme/package.nix
@@ -27,7 +27,11 @@ let
 
     buildInputs = [ libck ];
 
-    makeFlags = [ "PREFIX=${placeholder "out"}" ];
+    makeFlags = [
+      "PREFIX=${placeholder "out"}"
+      "AR:=$(AR)"
+      "RANLIB:=$(RANLIB)"
+    ];
   };
 in
 stdenv.mkDerivation {
@@ -49,7 +53,11 @@ stdenv.mkDerivation {
 
   buildInputs = [ libck ];
 
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "AR:=$(AR)"
+    "RANLIB:=$(RANLIB)"
+  ];
 
   meta = {
     homepage = "https://justinethier.github.io/cyclone/";
