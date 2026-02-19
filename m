From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.afdko: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:59:36 +0000
Message-ID: <492263.patch.7b1b556a3fee@nixpkgs.nixlore.dev>
In-Reply-To: <492263@nixpkgs.nixlore.dev>
References: <492263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492263/commits/7b1b556a3feefb72d6e9a816300d84fb981f55c8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/afdko/default.nix            | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
index e6ae003b8f7b..06e0be5c82f3 100644
--- a/pkgs/development/python-modules/afdko/default.nix
+++ b/pkgs/development/python-modules/afdko/default.nix
@@ -70,10 +70,16 @@ buildPythonPackage (finalAttrs: {
     })
   ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (toString [
-    "-Wno-error=incompatible-function-pointer-types"
-    "-Wno-error=int-conversion"
-  ]);
+  env = {
+    # Use system libxml2
+    FORCE_SYSTEM_LIBXML2 = true;
+  }
+  // lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=incompatible-function-pointer-types"
+      "-Wno-error=int-conversion"
+    ];
+  };
 
   # setup.py will always (re-)execute cmake in buildPhase
   dontConfigure = true;
@@ -95,9 +101,6 @@ buildPythonPackage (finalAttrs: {
   ++ fonttools.optional-dependencies.unicode
   ++ fonttools.optional-dependencies.woff;
 
-  # Use system libxml2
-  FORCE_SYSTEM_LIBXML2 = true;
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   preCheck = ''
