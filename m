From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde6Packages.sddm: split unwrapped build out of wrapper expression
Date: Fri, 26 Dec 2025 09:57:39 +0000
Message-ID: <474292.patch.d2b35e2bd18a@nixpkgs.nixlore.dev>
In-Reply-To: <474292@nixpkgs.nixlore.dev>
References: <474292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474292/commits/d2b35e2bd18a747ce8446ad9b7b97a759ccef617
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes overlaying sddm somewhat easier. Before:

  (self: super: {
    qt6Packages = super.qt6Packages.overrideScope (qtself: qtsuper: {
      sddm = qtsuper.sddm.override (o: {
        unwrapped = qtsuper.sddm.unwrapped.overrideAttrs (o: {
          patches = o.patches ++ [./sddm.patch];
        });
      });
    });
  })

After:

  (self: super: {
    qt6Packages = super.qt6Packages.overrideScope (qtself: qtsuper: {
      sddm-unwrapped = qtsuper.sddm-unwrapped.overrideAttrs (o: {
        patches = o.patches ++ [./sddm.patch];
      });
    })
  })
---
 .../display-managers/sddm/default.nix         | 20 +++++++++----------
 pkgs/top-level/qt6-packages.nix               |  1 +
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index f4f5e95c8ba6..6492b9c1684e 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -3,41 +3,41 @@
   callPackage,
   runCommand,
   wrapQtAppsHook,
-  unwrapped ? callPackage ./unwrapped.nix { },
+  sddm-unwrapped,
   extraPackages ? [ ],
 }:
 runCommand "sddm-wrapped"
   {
-    inherit (unwrapped) version outputs;
+    inherit (sddm-unwrapped) version outputs;
 
-    buildInputs = unwrapped.buildInputs ++ extraPackages;
+    buildInputs = sddm-unwrapped.buildInputs ++ extraPackages;
     nativeBuildInputs = [ wrapQtAppsHook ];
 
     strictDeps = true;
 
     passthru = {
-      inherit unwrapped;
-      inherit (unwrapped.passthru) tests;
+      unwrapped = sddm-unwrapped;
+      inherit (sddm-unwrapped.passthru) tests;
     };
 
-    meta = unwrapped.meta;
+    meta = sddm-unwrapped.meta;
   }
   ''
     mkdir -p $out/bin
 
-    cd ${unwrapped}
+    cd ${sddm-unwrapped}
 
     for i in *; do
       if [ "$i" == "bin" ]; then
         continue
       fi
-      ln -s ${unwrapped}/$i $out/$i
+      ln -s ${sddm-unwrapped}/$i $out/$i
     done
 
     for i in bin/*; do
-      makeQtWrapper ${unwrapped}/$i $out/$i --set SDDM_GREETER_DIR $out/bin
+      makeQtWrapper ${sddm-unwrapped}/$i $out/$i --set SDDM_GREETER_DIR $out/bin
     done
 
     mkdir -p $man
-    ln -s ${lib.getMan unwrapped}/* $man/
+    ln -s ${lib.getMan sddm-unwrapped}/* $man/
   ''
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 1f47e74579e3..c13b2585c3fc 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -138,6 +138,7 @@ makeScopeWithSplicing' {
         callPackage ../development/libraries/sailfish-access-control-plugin
           { };
 
+      sddm-unwrapped = kdePackages.callPackage ../applications/display-managers/sddm/unwrapped.nix { };
       sddm = kdePackages.callPackage ../applications/display-managers/sddm { };
 
       sierra-breeze-enhanced =
