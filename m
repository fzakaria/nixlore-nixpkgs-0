From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oilrush: fix evaluation errors
Date: Sun, 02 Nov 2025 10:49:14 +0000
Message-ID: <457769.patch.eb18ed10877f@nixpkgs.nixlore.dev>
In-Reply-To: <457769@nixpkgs.nixlore.dev>
References: <457769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457769/commits/eb18ed10877fb1957d3435edcca0b6e7cfcaba56
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oilrush/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/oi/oilrush/package.nix b/pkgs/by-name/oi/oilrush/package.nix
index e68c990512be..a04cd95e1dab 100644
--- a/pkgs/by-name/oi/oilrush/package.nix
+++ b/pkgs/by-name/oi/oilrush/package.nix
@@ -16,15 +16,13 @@
 
 let
   inherit (lib) makeLibraryPath;
+  url = config.oilrush.url or null;
+  sha256 = config.oilrush.sha256 or null;
 in
 
 stdenv.mkDerivation {
   name = "oilrush";
   src =
-    let
-      url = config.oilrush.url or null;
-      sha256 = config.oilrush.sha256 or null;
-    in
     assert url != null && sha256 != null;
     fetchurl { inherit url sha256; };
   shell = stdenv.shell;
@@ -130,7 +128,7 @@ stdenv.mkDerivation {
     '';
     homepage = "http://oilrush-game.com/";
     license = lib.licenses.unfree;
-    platforms = lib.platforms.linux;
+    platforms = if url != null && sha256 != null then lib.platforms.linux else [ ];
     hydraPlatforms = [ ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
