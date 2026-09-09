From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages: add withPackages to coq, refer to fixpoint in withPackages
Date: Wed, 09 Sep 2026 17:30:02 +0000
Message-ID: <561672.patch.0aaab1d828f1@nixpkgs.nixlore.dev>
In-Reply-To: <561672@nixpkgs.nixlore.dev>
References: <561672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561672/commits/0aaab1d828f1cb5279bdc65ae23b63071ef6948f
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/rocq-packages.nix | 44 ++++++++++++++++++++------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 8a8fd3fcaf55..0b8f8a92231b 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -19,6 +19,21 @@ let
     self: rocq-core:
     let
       callPackage = self.callPackage;
+
+      # The 'finalDrv' argument refers to the package in the scope.
+      # When drv is overridden, the withPackages won't follow the modification otherwise.
+      mkWithPackages =
+        drv: finalDrv:
+        drv.overrideAttrs (oldAttrs: {
+          passthru = (oldAttrs.passthru or { }) // {
+            withPackages =
+              f:
+              (callPackage ../applications/science/logic/coq/with-packages.nix {
+                coq = finalDrv;
+              })
+                (f self);
+          };
+        });
     in
     {
       inherit lib;
@@ -37,13 +52,17 @@ let
       };
       mkRocqDerivation = lib.makeOverridable (callPackage ../build-support/rocq { });
 
-      coq = callPackage ../applications/science/logic/coq {
-        ocamlPackages_4_09 = null;
-        ocamlPackages_4_10 = null;
-        ocamlPackages_4_12 = null;
-        inherit ocamlPackages_4_14 ocamlPackages_5_5;
-        inherit (rocq-core) version;
-      };
+      coq =
+        let
+          thisCoq = callPackage ../applications/science/logic/coq {
+            ocamlPackages_4_09 = null;
+            ocamlPackages_4_10 = null;
+            ocamlPackages_4_12 = null;
+            inherit ocamlPackages_4_14 ocamlPackages_5_5;
+            inherit (self.rocq-core) version;
+          };
+        in
+        mkWithPackages thisCoq self.coq;
 
       mkCoqDerivation =
         args:
@@ -55,16 +74,7 @@ let
           // args
         );
 
-      rocq-core = rocq-core.overrideAttrs (oldAttrs: {
-        passthru = (oldAttrs.passthru or { }) // {
-          withPackages =
-            f:
-            (callPackage ../applications/science/logic/coq/with-packages.nix {
-              coq = rocq-core;
-            })
-              (f self);
-        };
-      });
+      rocq-core = mkWithPackages rocq-core self.rocq-core;
 
       contribs = lib.recurseIntoAttrs (callPackage ../development/rocq-modules/contribs { });
 
