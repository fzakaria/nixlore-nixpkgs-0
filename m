From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] comic-relief: use installFonts hook
Date: Sun, 07 Jun 2026 18:49:44 +0000
Message-ID: <529223.patch.7d71f55a4207@nixpkgs.nixlore.dev>
In-Reply-To: <529223@nixpkgs.nixlore.dev>
References: <529223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529223/commits/7d71f55a42071628fe0297dff470e474175f2e24
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comic-relief/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/comic-relief/package.nix b/pkgs/by-name/co/comic-relief/package.nix
index 1d36c8a80d61..7ab4866de1a9 100644
--- a/pkgs/by-name/co/comic-relief/package.nix
+++ b/pkgs/by-name/co/comic-relief/package.nix
@@ -2,27 +2,32 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "comic-relief";
   version = "1.1";
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   src = fetchzip {
     url = "https://fontlibrary.org/assets/downloads/comic-relief/45c456b6db2aaf2f7f69ac66b5ac7239/comic-relief.zip";
     stripRoot = false;
     hash = "sha256-lvkMfaQvLMZ8F0Q5JnpmMsIAkR+XfihoHIoS4z5QEvA=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/etc/fonts/conf.d
-    mkdir -p $out/share/doc/${pname}-${version}
-    mkdir -p $out/share/fonts/truetype
     cp -v ${./comic-sans-ms-alias.conf}     $out/etc/fonts/conf.d/30-comic-sans-ms.conf
-    cp *.ttf      -d $out/share/fonts/truetype
-    cp FONTLOG.txt -d $out/share/doc/${pname}-${version}
+    install -D FONTLOG.txt -t $doc/share/doc/${pname}-${version}
 
     runHook postInstall
   '';
