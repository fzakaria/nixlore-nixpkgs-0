From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] picard: explain why add chromaprint
Date: Mon, 05 Oct 2026 12:58:21 +0000
Message-ID: <570508.patch.de29de8d984f@nixpkgs.nixlore.dev>
In-Reply-To: <570508@nixpkgs.nixlore.dev>
References: <570508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570508/commits/de29de8d984f1aa855da7c6aeccd97213174159a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 531b30c2cea4..a014cc2ec276 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -4,12 +4,12 @@
   python313Packages,
   fetchFromGitHub,
 
-  chromaprint,
   gettext,
   qt5,
 
   enablePlayback ? true,
   gst_all_1,
+  chromaprint,
 
   writableTmpDirAsHomeHook,
   versionCheckHook,
@@ -61,11 +61,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "pyobjc-framework-Cocoa"
   ];
 
-  dependencies =
+  dependencies = [
+    chromaprint # Not strictly required, but added for fpcalc in the wrapper
+  ]
+  ++ (
     with pythonPackages;
     [
       charset-normalizer
-      chromaprint
       discid
       fasteners
       markdown
@@ -78,7 +80,8 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       pyobjc-core
       pyobjc-framework-Cocoa
-    ];
+    ]
+  );
 
   # Not reporting any of these issues because the next upstream version will
   # include many breaking changes and this might not be relevant.
