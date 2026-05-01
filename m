From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libertinus: use installFonts
Date: Fri, 01 May 2026 21:58:01 +0000
Message-ID: <515634.patch.fee5f4012e0e@nixpkgs.nixlore.dev>
In-Reply-To: <515634@nixpkgs.nixlore.dev>
References: <515634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515634/commits/fee5f4012e0e6334eb045773c8ecb711103c418d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libertinus/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libertinus/package.nix b/pkgs/by-name/li/libertinus/package.nix
index 212a0eb1eca2..ea11f10d53c0 100644
--- a/pkgs/by-name/li/libertinus/package.nix
+++ b/pkgs/by-name/li/libertinus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
   zstd,
 }:
 
@@ -14,15 +15,15 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-JQZ3ySnTd1owkTZDWUN5ryZKwu8oAQNaody+MLm+I6Y=";
   };
 
-  nativeBuildInputs = [ zstd ];
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
-  installPhase = ''
-    runHook preInstall
-
-    install -m644 -Dt $out/share/fonts/opentype static/OTF/*.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [
+    installFonts
+    zstd
+  ];
 
   meta = {
     description = "Libertinus font family";
