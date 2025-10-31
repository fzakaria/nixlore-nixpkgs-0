From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclone-scheme: fix cross compilation
Date: Fri, 31 Oct 2025 18:13:18 +0000
Message-ID: <457318.patch.b1e1468adc00@nixpkgs.nixlore.dev>
In-Reply-To: <457318@nixpkgs.nixlore.dev>
References: <457318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457318/commits/b1e1468adc000430ff855ed3f2aab8c0a872665a
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclone-scheme/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyclone-scheme/package.nix b/pkgs/by-name/cy/cyclone-scheme/package.nix
index ee9618ae9a16..0a47d6ea3c1d 100644
--- a/pkgs/by-name/cy/cyclone-scheme/package.nix
+++ b/pkgs/by-name/cy/cyclone-scheme/package.nix
@@ -25,7 +25,11 @@ let
 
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
@@ -45,7 +49,11 @@ stdenv.mkDerivation {
 
   buildInputs = [ libck ];
 
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "AR:=$(AR)"
+    "RANLIB:=$(RANLIB)"
+  ];
 
   meta = {
     homepage = "https://justinethier.github.io/cyclone/";
