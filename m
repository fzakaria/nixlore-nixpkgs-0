From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ccsymbols: use installFonts
Date: Mon, 18 May 2026 22:33:46 +0000
Message-ID: <521744.patch.adef4cf5eaef@nixpkgs.nixlore.dev>
In-Reply-To: <521744@nixpkgs.nixlore.dev>
References: <521744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521744/commits/adef4cf5eaef039bee468cfde8f4f216e4d5d475
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccsymbols/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cc/ccsymbols/package.nix b/pkgs/by-name/cc/ccsymbols/package.nix
index f9132d165e3e..52d3092c1779 100644
--- a/pkgs/by-name/cc/ccsymbols/package.nix
+++ b/pkgs/by-name/cc/ccsymbols/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
   unzip,
 }:
 
@@ -16,15 +17,15 @@ stdenvNoCC.mkDerivation rec {
 
   sourceRoot = ".";
 
-  nativeBuildInputs = [ unzip ];
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 CCSymbols.* -t $out/share/fonts/ccsymbols
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [
+    installFonts
+    unzip
+  ];
 
   passthru = { inherit pname version; };
 
