From: "Seudonym" <wk170179@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] victor-mono: use installFonts
Date: Thu, 04 Jun 2026 19:12:03 +0000
Message-ID: <528081.patch.e972afeb0371@nixpkgs.nixlore.dev>
In-Reply-To: <528081@nixpkgs.nixlore.dev>
References: <528081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528081/commits/e972afeb0371d4cd2bcad976bab807134ea80c91
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/victor-mono/package.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/vi/victor-mono/package.nix b/pkgs/by-name/vi/victor-mono/package.nix
index 7702c81cb644..94b215d79f48 100644
--- a/pkgs/by-name/vi/victor-mono/package.nix
+++ b/pkgs/by-name/vi/victor-mono/package.nix
@@ -2,8 +2,8 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
-
 stdenvNoCC.mkDerivation rec {
   pname = "victor-mono";
   version = "1.5.6";
@@ -21,22 +21,20 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-PnCCU7PO+XcxUk445sU5xVl8XqdSPJighjtDTqI6qiw=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/share/fonts/"
-
-    mv OTF $out/share/fonts/opentype
-    mv TTF $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
   meta = {
     description = "Free programming font with cursive italics and ligatures";
     homepage = "https://rubjo.github.io/victor-mono";
     license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ jpotier ];
+    maintainers = with lib.maintainers; [
+      jpotier
+      seudonym
+    ];
     platforms = lib.platforms.all;
   };
 }
