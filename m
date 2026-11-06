From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veracrypt: 1.26.30 -> 1.26.31
Date: Fri, 06 Nov 2026 22:40:24 +0000
Message-ID: <584188.patch.b382a37b10e8@nixpkgs.nixlore.dev>
In-Reply-To: <584188@nixpkgs.nixlore.dev>
References: <584188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584188/commits/b382a37b10e871f244ef4bc8912fc720846a9e61
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/veracrypt/VeraCrypt/releases/tag/VeraCrypt_1.26.31
Diff: https://github.com/veracrypt/VeraCrypt/compare/VeraCrypt_1.26.30...VeraCrypt_1.26.31

(cherry picked from commit ff8816af0ed982e8b6dbd243d8e73a1186139597)
---
 pkgs/by-name/ve/veracrypt/package.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ve/veracrypt/package.nix b/pkgs/by-name/ve/veracrypt/package.nix
index a9b4a113c318..6ebcbbbef941 100644
--- a/pkgs/by-name/ve/veracrypt/package.nix
+++ b/pkgs/by-name/ve/veracrypt/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "veracrypt";
-  version = "1.26.30";
+  version = "1.26.31";
 
   src = fetchFromGitHub {
     owner = "veracrypt";
     repo = "VeraCrypt";
     tag = "VeraCrypt_${finalAttrs.version}";
-    hash = "sha256-sjccuVsHU9C76tgRRw8Ew8scaDOT900+/7SnpqRjPRQ=";
+    hash = "sha256-9lmaXQA2RPXlbOSTfkE5c0UN4FkA05WF2oG2VnvUPyk=";
   };
 
   patches = [
@@ -62,13 +62,22 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   installPhase = ''
-    install -Dm 755 Main/veracrypt "$out/bin/veracrypt"
-    install -Dm 444 Resources/Icons/VeraCrypt-256x256.xpm "$out/share/pixmaps/veracrypt.xpm"
-    install -Dm 444 License.txt -t "$out/share/doc/veracrypt/"
+    install -Dm755 Main/veracrypt "$out/bin/veracrypt"
+    install -Dm444 License.txt -t "$out/share/doc/veracrypt/"
     install -d $out/share/applications
+
+    for size in 16 22 24 32 48 64 128 256 512; do
+      install -Dm444 "Resources/Icons/VeraCrypt-''${size}x''${size}.png" \
+        "$out/share/icons/hicolor/''${size}x''${size}/apps/veracrypt.png"
+    done
+
+    install -Dm444 "Resources/Icons/VeraCrypt.svg" \
+      "$out/share/icons/hicolor/scalable/apps/veracrypt.svg"
+    install -Dm444 "Resources/Icons/VeraCrypt-symbolic.svg" \
+      "$out/share/icons/hicolor/symbolic/apps/veracrypt-symbolic.svg"
+
     substitute Setup/Linux/veracrypt.desktop $out/share/applications/veracrypt.desktop \
-      --replace-fail "Exec=/usr/bin/veracrypt" "Exec=$out/bin/veracrypt" \
-      --replace-fail "Icon=veracrypt" "Icon=veracrypt.xpm"
+      --replace-fail "Exec=/usr/bin/veracrypt" "Exec=$out/bin/veracrypt"
   '';
 
   meta = {
