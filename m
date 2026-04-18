From: "Emiliano Panaro" <dev@ronapa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] revpdf-editor: fix formatting and enable strictDeps/structuredAttrs
Date: Sat, 18 Apr 2026 21:30:45 +0000
Message-ID: <511238.patch.207339d93bc3@nixpkgs.nixlore.dev>
In-Reply-To: <511238@nixpkgs.nixlore.dev>
References: <511238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511238/commits/207339d93bc346f98f08e111fa2aa822bbd638fd
X-GitHub-Login: e1618033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 12 ++++++------
 pkgs/by-name/re/revpdf-editor/package.nix |  5 +++--
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 304b1915b0a9..3cfad6f79ecd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7516,18 +7516,18 @@
     githubId = 757125;
     name = "Dzmitry Lahoda";
   };
-  e1618033 = {
-    email  = "dev@ronapa.com";
-    github = "e1618033";
-    githubId = 277340975;
-    name   = "Emiliano Panaro";
-  };
   e-v-o-l-v-e = {
     email = "oss@imp-network.com";
     github = "e-v-o-l-v-e";
     githubId = 84813895;
     name = "Ivanoe Megnin-Preiss";
   };
+  e1618033 = {
+    email = "dev@ronapa.com";
+    github = "e1618033";
+    githubId = 277340975;
+    name = "Emiliano Panaro";
+  };
   e1mo = {
     email = "nixpkgs@e1mo.de";
     matrix = "@e1mo:chaos.jetzt";
diff --git a/pkgs/by-name/re/revpdf-editor/package.nix b/pkgs/by-name/re/revpdf-editor/package.nix
index e8651bf5a36f..be2a31532161 100644
--- a/pkgs/by-name/re/revpdf-editor/package.nix
+++ b/pkgs/by-name/re/revpdf-editor/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
 }:
 
-appimageTools.wrapType2 rec {
+appimageTools.wrapType2 {
   pname = "revpdf-editor";
   version = "1.0";
 
@@ -28,6 +28,7 @@ appimageTools.wrapType2 rec {
     homepage = "https://revpdf.com";
     license = licenses.unfree; # o la licenza corretta
     platforms = [ "x86_64-linux" ];
-    maintainers = [ maintainers.e1618033 ]; # solo se contribuisci a nixpkgs
+    maintainers = with maintainers; [ e1618033 ];
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
   };
 }
