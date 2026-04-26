From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libre-caslon: use installFonts
Date: Sun, 26 Apr 2026 22:12:59 +0000
Message-ID: <513799.patch.bce94c7a8967@nixpkgs.nixlore.dev>
In-Reply-To: <513799@nixpkgs.nixlore.dev>
References: <513799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513799/commits/bce94c7a8967bfbf89e3368a735ed8fdda40d8bb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-caslon/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libre-caslon/package.nix b/pkgs/by-name/li/libre-caslon/package.nix
index 18ad5a292589..c1584ea5e06a 100644
--- a/pkgs/by-name/li/libre-caslon/package.nix
+++ b/pkgs/by-name/li/libre-caslon/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,17 +29,17 @@ stdenv.mkDerivation rec {
 
   sourceRoot = ".";
 
-  installPhase = ''
-    mkdir -p $out/share/fonts/opentype
-    mkdir -p $out/share/doc/${pname}-${version}
-    cp -v "libre-caslon-text-${version}-src/fonts/OTF/"*.otf $out/share/fonts/opentype/
-    cp -v "libre-caslon-display-${version}-src/fonts/OTF/"*.otf $out/share/fonts/opentype/
-    cp -v libre-caslon-text-${version}-src/README.md libre-caslon-text-${version}-src/FONTLOG.txt $out/share/doc/${pname}-${version}
+  nativeBuildInputs = [ installFonts ];
+
+  postInstall = ''
+    install -Dm444 \
+      libre-caslon-text-${version}-src/{README.md,FONTLOG.txt} \
+      -t $out/share/doc/${pname}-${version}
   '';
 
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
-  outputHash = "05aajwny99yqzn1nnq1blx6h7rl54x056y12hyawfbigkzxhscns";
+  outputHash = "sha256-hIfkLzUzpiWN6Z+L7RZqX0+h8e6RFbmQ3kRXGe3uxjw=";
 
   meta = {
     description = "Caslon fonts based on hand-lettered American Caslons of 1960s";
