From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] arandr: cleanup
Date: Mon, 01 Sep 2025 19:28:32 +0000
Message-ID: <439302.patch.307412d9e251@nixpkgs.nixlore.dev>
In-Reply-To: <439302@nixpkgs.nixlore.dev>
References: <439302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439302/commits/307412d9e2511fcfc063d736f9f1253f1026f01b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arandr/package.nix | 33 ++++++++++++++++--------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
index 363816540a5b..192bbdcc5e51 100644
--- a/pkgs/by-name/ar/arandr/package.nix
+++ b/pkgs/by-name/ar/arandr/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  fetchurl,
   fetchFromGitLab,
   python3Packages,
   gobject-introspection,
@@ -29,32 +28,36 @@ buildPythonApplication rec {
   patches = [ ./gzip-timestamp-fix.patch ];
   patchFlags = [ "-p0" ];
 
-  preBuild = ''
-    rm -rf data/po/*
-  '';
-
-  # no tests
-  doCheck = false;
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook3
+  ];
 
   buildInputs = [
     docutils
     gsettings-desktop-schemas
     gtk3
   ];
-  nativeBuildInputs = [
-    gobject-introspection
-    wrapGAppsHook3
-  ];
+
   propagatedBuildInputs = [
     xrandr
     pygobject3
   ];
 
-  meta = with lib; {
-    homepage = "https://christian.amsuess.com/tools/arandr/";
+  preBuild = ''
+    rm -rf data/po/*
+  '';
+
+  # no tests
+  doCheck = false;
+
+  meta = {
     description = "Simple visual front end for XRandR";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ gepbird ];
+    homepage = "https://christian.amsuess.com/tools/arandr/";
+    license = lib.licenses.gpl3;
     mainProgram = "arandr";
+    maintainers = with lib.maintainers; [
+      gepbird
+    ];
   };
 }
