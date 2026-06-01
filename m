From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gdbgui: reorder
Date: Mon, 01 Jun 2026 16:59:27 +0000
Message-ID: <526789.patch.e98de2644669@nixpkgs.nixlore.dev>
In-Reply-To: <526789@nixpkgs.nixlore.dev>
References: <526789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526789/commits/e98de2644669c7b6226cd419e03432c2c92a7963
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/misc/gdbgui/default.nix | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/misc/gdbgui/default.nix b/pkgs/development/tools/misc/gdbgui/default.nix
index af8aeda8b00a..83caba33ede6 100644
--- a/pkgs/development/tools/misc/gdbgui/default.nix
+++ b/pkgs/development/tools/misc/gdbgui/default.nix
@@ -7,10 +7,20 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gdbgui";
-
   version = "0.15.3.0";
   pyproject = true;
 
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-/HyFE0JnoN03CDyCQCo/Y9RyH4YOMoeB7khReIb8t7Y=";
+  };
+
+  postPatch = ''
+    echo ${finalAttrs.version} > gdbgui/VERSION.txt
+    # relax version requirements
+    sed -i 's/==.*$//' requirements.txt
+  '';
+
   build-system = with python3Packages; [ setuptools ];
 
   buildInputs = [ gdb ];
@@ -23,17 +33,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pygments
   ];
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-/HyFE0JnoN03CDyCQCo/Y9RyH4YOMoeB7khReIb8t7Y=";
-  };
-
-  postPatch = ''
-    echo ${finalAttrs.version} > gdbgui/VERSION.txt
-    # relax version requirements
-    sed -i 's/==.*$//' requirements.txt
-  '';
-
   postInstall = ''
     wrapProgram $out/bin/gdbgui \
       --prefix PATH : ${lib.makeBinPath [ gdb ]}
