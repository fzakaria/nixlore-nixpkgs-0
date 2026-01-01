From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paratype-pt-serif: move src to google fonts, ofl license
Date: Thu, 01 Jan 2026 21:55:22 +0000
Message-ID: <476049.patch.5a3116cfb494@nixpkgs.nixlore.dev>
In-Reply-To: <476049@nixpkgs.nixlore.dev>
References: <476049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476049/commits/5a3116cfb49401c9a5a5415790a753bb7dd5c045
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paratype-pt-serif/package.nix | 34 ++++++++-----------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/pa/paratype-pt-serif/package.nix b/pkgs/by-name/pa/paratype-pt-serif/package.nix
index b23b3804db3e..f84c4f0df42b 100644
--- a/pkgs/by-name/pa/paratype-pt-serif/package.nix
+++ b/pkgs/by-name/pa/paratype-pt-serif/package.nix
@@ -1,41 +1,37 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchFromGitHub,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "paratype-pt-serif";
-  version = "2.005";
-
-  src = fetchzip {
-    urls = [
-      "https://company.paratype.com/system/attachments/634/original/ptserif.zip"
-      "http://rus.paratype.ru/system/attachments/634/original/ptserif.zip"
-    ];
-    stripRoot = false;
-    hash = "sha256-4L3t5NEHmj975fn8eBAkRUO1OL0xseNp9g7k7tt/O2c=";
+  version = "1.000";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "fonts";
+    rev = "a4f3deeca2d7547351ff746f7bf3b51f5528dbcf";
+    hash = "sha256-HpA4r5VqAVtPFY9ltRUeZERNfyFRkAvwununoDF+5mk=";
+    rootDir = "ofl/ptserif";
   };
 
   installPhase = ''
     runHook preInstall
 
     install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 *.txt -t $out/share/doc/paratype
 
     runHook postInstall
   '';
 
   meta = {
-    homepage = "http://www.paratype.ru/public/";
+    homepage = "https://www.paratype.ru/catalog/font/pt/pt-serif";
     description = "Open Paratype font";
-
-    license = lib.licenses.paratype;
-    # no commercial distribution of the font on its own
-    # must rename on modification
-    # http://www.paratype.ru/public/pt_openlicense.asp
-
+    license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ raskin ];
+    maintainers = with lib.maintainers; [
+      raskin
+      pancaek
+    ];
   };
 }
