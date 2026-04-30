From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plover_5: fix darwin build
Date: Thu, 30 Apr 2026 04:42:46 +0000
Message-ID: <514946.patch.47f45a7fb4ab@nixpkgs.nixlore.dev>
In-Reply-To: <514946@nixpkgs.nixlore.dev>
References: <514946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514946/commits/47f45a7fb4abd206057f0d0ddc3013930787e378
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plover/5.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/plover/5.nix b/pkgs/development/python-modules/plover/5.nix
index ce411a70335d..1abbf78609e9 100644
--- a/pkgs/development/python-modules/plover/5.nix
+++ b/pkgs/development/python-modules/plover/5.nix
@@ -30,6 +30,10 @@
   wrapQtAppsHook,
   hidapi,
   xkbcommon,
+  pyobjc-framework-Quartz,
+  pyobjc-framework-Cocoa,
+  appnope,
+  pyobjc-core,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -75,7 +79,6 @@ buildPythonPackage (finalAttrs: {
   ];
   dependencies = [
     appdirs
-    evdev
     hidapi
     packaging
     pkginfo
@@ -93,7 +96,14 @@ buildPythonPackage (finalAttrs: {
     xkbcommon
     xlib
   ]
-  ++ readme-renderer.optional-dependencies.md;
+  ++ readme-renderer.optional-dependencies.md
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ evdev ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    appnope
+    pyobjc-core
+    pyobjc-framework-Cocoa
+    pyobjc-framework-Quartz
+  ];
   nativeBuildInputs = [
     wrapQtAppsHook
   ];
@@ -134,6 +144,5 @@ buildPythonPackage (finalAttrs: {
     ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
