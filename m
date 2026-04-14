From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresql: simplify postgresqlWithPackages function
Date: Tue, 14 Apr 2026 12:34:39 +0000
Message-ID: <509949.patch.5d4112fb2b5c@nixpkgs.nixlore.dev>
In-Reply-To: <509949@nixpkgs.nixlore.dev>
References: <509949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509949/commits/5d4112fb2b5ce7dc35fee11b731cb1a7f32f7c69
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 128 +++++++++++-------------
 1 file changed, 56 insertions(+), 72 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 5b4b355c80f4..726e98780114 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -159,6 +159,61 @@ let
 
       dlSuffix = if olderThan "16" then ".so" else stdenv.hostPlatform.extensions.sharedLibrary;
 
+      postgresqlWithPackages =
+        postgresql: f:
+        let
+          installedExtensions = f postgresql.pkgs;
+          recurse = postgresqlWithPackages postgresql;
+          finalPackage = buildEnv {
+            pname = "${postgresql.pname}-and-plugins";
+            inherit (postgresql) version;
+            paths = installedExtensions ++ [
+              # consider keeping in-sync with `postBuild` below
+              postgresql
+              postgresql.man # in case user installs this into environment
+            ];
+
+            pathsToLink = [
+              "/"
+              "/bin"
+              "/share/postgresql/extension"
+              # Unbreaks Omnigres' build system
+              "/share/postgresql/timezonesets"
+              "/share/postgresql/tsearch_data"
+            ];
+
+            nativeBuildInputs = [ makeBinaryWrapper ];
+            postBuild =
+              let
+                args = lib.concatMap (ext: ext.wrapperArgs or [ ]) installedExtensions;
+              in
+              ''
+                wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
+              '';
+
+            passthru = {
+              inherit installedExtensions;
+              inherit (postgresql)
+                pkgs
+                psqlSchema
+                ;
+
+              pg_config = postgresql.pg_config.override {
+                outputs = {
+                  out = finalPackage;
+                  man = finalPackage;
+                };
+              };
+
+              withJIT = recurse (_: installedExtensions ++ [ postgresql.jit ]);
+              withoutJIT = recurse (_: lib.remove postgresql.jit installedExtensions);
+
+              withPackages = f': recurse (ps: installedExtensions ++ f' ps);
+            };
+          };
+        in
+        finalPackage;
+
       stdenv' =
         if !stdenv.cc.isClang then
           overrideCC llvmPackages.stdenv (
@@ -585,10 +640,7 @@ let
             in
             import ./ext.nix newSelf newSuper;
 
-          withPackages = postgresqlWithPackages {
-            inherit buildEnv lib makeBinaryWrapper;
-            postgresql = this;
-          };
+          withPackages = postgresqlWithPackages this;
 
           pg_config = buildPackages.callPackage ./pg_config.nix {
             inherit (finalAttrs) finalPackage;
@@ -641,74 +693,6 @@ let
       };
     });
 
-  postgresqlWithPackages =
-    {
-      postgresql,
-      buildEnv,
-      lib,
-      makeBinaryWrapper,
-    }:
-    f:
-    let
-      installedExtensions = f postgresql.pkgs;
-      recurse = postgresqlWithPackages {
-        inherit
-          buildEnv
-          lib
-          makeBinaryWrapper
-          postgresql
-          ;
-      };
-      finalPackage = buildEnv {
-        pname = "${postgresql.pname}-and-plugins";
-        inherit (postgresql) version;
-        paths = installedExtensions ++ [
-          # consider keeping in-sync with `postBuild` below
-          postgresql
-          postgresql.man # in case user installs this into environment
-        ];
-
-        pathsToLink = [
-          "/"
-          "/bin"
-          "/share/postgresql/extension"
-          # Unbreaks Omnigres' build system
-          "/share/postgresql/timezonesets"
-          "/share/postgresql/tsearch_data"
-        ];
-
-        nativeBuildInputs = [ makeBinaryWrapper ];
-        postBuild =
-          let
-            args = lib.concatMap (ext: ext.wrapperArgs or [ ]) installedExtensions;
-          in
-          ''
-            wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
-          '';
-
-        passthru = {
-          inherit installedExtensions;
-          inherit (postgresql)
-            pkgs
-            psqlSchema
-            ;
-
-          pg_config = postgresql.pg_config.override {
-            outputs = {
-              out = finalPackage;
-              man = finalPackage;
-            };
-          };
-
-          withJIT = recurse (_: installedExtensions ++ [ postgresql.jit ]);
-          withoutJIT = recurse (_: lib.remove postgresql.jit installedExtensions);
-
-          withPackages = f': recurse (ps: installedExtensions ++ f' ps);
-        };
-      };
-    in
-    finalPackage;
-
 in
 # passed by <major>.nix
 versionArgs:
