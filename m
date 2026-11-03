From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pypdf: drop rec in optional-dependencies
Date: Tue, 03 Nov 2026 00:12:13 +0000
Message-ID: <582482.patch.737f666e0de2@nixpkgs.nixlore.dev>
In-Reply-To: <582482@nixpkgs.nixlore.dev>
References: <582482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582482/commits/737f666e0de22f52c6fe6faff41cddf4bfca9df5
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypdf/default.nix          | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 9a713fa3920e..8f9037f1849e 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -24,9 +24,6 @@
   pytestCheckHook,
   pytest-timeout,
 }:
-let
-  brotliPackage = brotli;
-in
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
   version = "6.21.4";
@@ -59,17 +56,21 @@ buildPythonPackage (finalAttrs: {
     myst-parser
   ];
 
-  optional-dependencies = rec {
-    full = crypto ++ fonts ++ image ++ rtl_text ++ brotli;
-    brotli = [ brotliPackage ];
-    crypto = [ cryptography ];
-    fonts = [ fonttools ];
-    image = [ pillow ];
-    rtl_text = [
-      arabic-reshaper
-      python-bidi
-    ];
-  };
+  optional-dependencies =
+    let
+      deps = finalAttrs.passthru.optional-dependencies;
+    in
+    {
+      full = deps.crypto ++ deps.fonts ++ deps.image ++ deps.rtl_text ++ deps.brotli;
+      brotli = [ brotli ];
+      crypto = [ cryptography ];
+      fonts = [ fonttools ];
+      image = [ pillow ];
+      rtl_text = [
+        arabic-reshaper
+        python-bidi
+      ];
+    };
 
   pythonImportsCheck = [ "pypdf" ];
 
