From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gdbgui: use finalAttrs
Date: Mon, 01 Jun 2026 16:59:25 +0000
Message-ID: <526789.patch.712ab844bee9@nixpkgs.nixlore.dev>
In-Reply-To: <526789@nixpkgs.nixlore.dev>
References: <526789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526789/commits/712ab844bee9fdeae873125c9785ae4f2073e6d4
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switches from rec to finalAttrs and uses the more idiomatic dependencies
instead of propagatedBuildInputs
---
 pkgs/development/tools/misc/gdbgui/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/gdbgui/default.nix b/pkgs/development/tools/misc/gdbgui/default.nix
index a64c37640a15..7451dbca5aa9 100644
--- a/pkgs/development/tools/misc/gdbgui/default.nix
+++ b/pkgs/development/tools/misc/gdbgui/default.nix
@@ -5,7 +5,7 @@
   gdb,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gdbgui";
 
   version = "0.15.3.0";
@@ -22,12 +22,12 @@ python3Packages.buildPythonApplication rec {
   ];
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-/HyFE0JnoN03CDyCQCo/Y9RyH4YOMoeB7khReIb8t7Y=";
   };
 
   postPatch = ''
-    echo ${version} > gdbgui/VERSION.txt
+    echo ${finalAttrs.version} > gdbgui/VERSION.txt
     # relax version requirements
     sed -i 's/==.*$//' requirements.txt
   '';
@@ -51,4 +51,4 @@ python3Packages.buildPythonApplication rec {
       dump_stack
     ];
   };
-}
+})
