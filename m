From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjfx: remove gtk2 support from openjfx17, cleanup
Date: Fri, 24 Jul 2026 03:41:36 +0000
Message-ID: <545111.patch.d306537ce510@nixpkgs.nixlore.dev>
In-Reply-To: <545111@nixpkgs.nixlore.dev>
References: <545111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545111/commits/d306537ce510b5ccd0e52d2b800ef14ad174b9fa
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjfx/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index 3cd764dfda16..5194abbd0eaf 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -13,7 +13,6 @@
   python3,
   ruby,
 
-  gtk2,
   gtk3,
   libxtst,
   libxxf86vm,
@@ -91,6 +90,14 @@ stdenv.mkDerivation {
           ];
           hash = "sha256-WuJtzPy0IV4xvn+i5xeDqekWO0VR2GIfsYKkEmh8KKU=";
         })
+        # Drop GTK2 support
+        (fetchpatch2 {
+          url = "https://github.com/openjdk/jfx/commit/63635ee8160ba6507d625c44320b58e2f9bfb87a.patch?full_index=1";
+          includes = [
+            "buildSrc/linux.gradle"
+          ];
+          hash = "sha256-p2vRy8jA/JJBGCC5irV3gGbcJqChFNi+ViMeQ1wjtU0=";
+        })
       ]
   );
 
@@ -105,7 +112,6 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    gtk2
     gtk3
     libxtst
     libxxf86vm
