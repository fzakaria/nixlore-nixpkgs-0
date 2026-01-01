From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] paratype-pt-sans: move src to google fonts, ofl license
Date: Thu, 01 Jan 2026 21:55:21 +0000
Message-ID: <476049.patch.ab0f6e4182c9@nixpkgs.nixlore.dev>
In-Reply-To: <476049@nixpkgs.nixlore.dev>
References: <476049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476049/commits/ab0f6e4182c973c4ef31300adaeb9292435dcec6
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paratype-pt-sans/package.nix | 34 +++++++++-----------
 1 file changed, 15 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/pa/paratype-pt-sans/package.nix b/pkgs/by-name/pa/paratype-pt-sans/package.nix
index f57cca833bbd..000ac93e602b 100644
--- a/pkgs/by-name/pa/paratype-pt-sans/package.nix
+++ b/pkgs/by-name/pa/paratype-pt-sans/package.nix
@@ -1,41 +1,37 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchFromGitHub,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "paratype-pt-sans";
-  version = "2.005";
-
-  src = fetchzip {
-    urls = [
-      "https://company.paratype.com/system/attachments/629/original/ptsans.zip"
-      "http://rus.paratype.ru/system/attachments/629/original/ptsans.zip"
-    ];
-    stripRoot = false;
-    hash = "sha256-34TqYXtWzkAstaGQBhJy+/hVk5tg6ZvHZ/kvUroWVLs=";
+  version = "2.003";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "fonts";
+    rev = "a4f3deeca2d7547351ff746f7bf3b51f5528dbcf";
+    hash = "sha256-44G9Pdi4GxeC9hzvCKuE7AmHyjVrjzalr3XZOgl3l6o=";
+    rootDir = "ofl/ptsans";
   };
 
   installPhase = ''
     runHook preInstall
 
     install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 *.txt -t $out/share/doc/paratype
 
     runHook postInstall
   '';
 
   meta = {
-    homepage = "http://www.paratype.ru/public/";
+    homepage = "https://www.paratype.ru/catalog/font/pt/pt-sans";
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
