From: "Endo Renberg" <endorenberg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tclPackages: define tcl8Packages and tcl9Packages
Date: Wed, 13 Aug 2025 14:30:52 +0000
Message-ID: <433414.patch.c1b246b8fc71@nixpkgs.nixlore.dev>
In-Reply-To: <433414@nixpkgs.nixlore.dev>
References: <433414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433414/commits/c1b246b8fc71f25beb943509433be8e1b452050e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81e3e9bedb33..40c7c484db74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2858,7 +2858,7 @@ with pkgs;
 
   exiftool = perlPackages.ImageExifTool;
 
-  expect = tclPackages.expect;
+  expect = tcl8Packages.expect;
 
   Fabric = with python3Packages; toPythonApplication fabric;
 
@@ -6617,10 +6617,21 @@ with pkgs;
   tcl-8_6 = callPackage ../development/interpreters/tcl/8.6.nix { };
   tcl-9_0 = callPackage ../development/interpreters/tcl/9.0.nix { };
 
-  # We don't need versioned package sets thanks to the tcl stubs mechanism
-  tclPackages = recurseIntoAttrs (callPackage ./tcl-packages.nix { });
+  tclPackages = tcl8Packages;
+  tcl8Packages = recurseIntoAttrs (
+    callPackage ./tcl-packages.nix {
+      tcl = tcl-8_6;
+      tk = tk-8_6;
+    }
+  );
+  tcl9Packages = recurseIntoAttrs (
+    callPackage ./tcl-packages.nix {
+      tcl = tcl-9_0;
+      tk = tk-9_0;
+    }
+  );
 
-  tclreadline = tclPackages.tclreadline;
+  tclreadline = tcl8Packages.tclreadline;
 
   wasm = ocamlPackages.wasm;
 
