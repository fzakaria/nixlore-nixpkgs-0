From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "`postgresql`: fix overrides being forgotten on `withPackages`"
Date: Sat, 14 Feb 2026 21:38:01 +0000
Message-ID: <490513.patch.6681cb540ea4@nixpkgs.nixlore.dev>
In-Reply-To: <490513@nixpkgs.nixlore.dev>
References: <490513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490513/commits/6681cb540ea4cb364f520b9d707e906f75934614
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 106 ++++++++++++------------
 1 file changed, 53 insertions(+), 53 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index e7dacf2fdfb7..6b1158e06aa0 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -555,64 +555,64 @@ let
           (withBlocksize == null && withWalBlocksize == null);
       installCheckTarget = "check-world";
 
-      passthru = {
-        inherit dlSuffix;
-
-        psqlSchema = lib.versions.major version;
-
-        withJIT =
-          if jitSupport then
-            finalAttrs.finalPackage.withPackages (_: [ finalAttrs.finalPackage.jit ])
-          else
-            null;
-        withoutJIT = finalAttrs.finalPackage;
+      passthru =
+        let
+          this = self.callPackage generic args;
+        in
+        {
+          inherit dlSuffix;
+
+          psqlSchema = lib.versions.major version;
+
+          withJIT = if jitSupport then this.withPackages (_: [ this.jit ]) else null;
+          withoutJIT = this;
+
+          pkgs =
+            let
+              scope = {
+                inherit
+                  jitSupport
+                  pythonSupport
+                  perlSupport
+                  tclSupport
+                  ;
+                inherit (llvmPackages) llvm;
+                postgresql = this;
+                stdenv = stdenv';
+                postgresqlTestExtension = newSuper.callPackage ./postgresqlTestExtension.nix { };
+                postgresqlBuildExtension = newSuper.callPackage ./postgresqlBuildExtension.nix { };
+              };
+              newSelf = self // scope;
+              newSuper = {
+                callPackage = newScope (scope // this.pkgs);
+              };
+            in
+            import ./ext.nix newSelf newSuper;
+
+          withPackages = postgresqlWithPackages {
+            inherit buildEnv lib makeBinaryWrapper;
+            postgresql = this;
+          };
 
-        pkgs =
-          let
-            scope = {
-              inherit
-                jitSupport
-                pythonSupport
-                perlSupport
-                tclSupport
-                ;
-              inherit (llvmPackages) llvm;
-              postgresql = finalAttrs.finalPackage;
-              stdenv = stdenv';
-              postgresqlTestExtension = newSuper.callPackage ./postgresqlTestExtension.nix { };
-              postgresqlBuildExtension = newSuper.callPackage ./postgresqlBuildExtension.nix { };
-            };
-            newSelf = self // scope;
-            newSuper = {
-              callPackage = newScope (scope // finalAttrs.finalPackage.pkgs);
+          pg_config = buildPackages.callPackage ./pg_config.nix {
+            inherit (finalAttrs) finalPackage;
+            outputs = {
+              out = lib.getOutput "out" finalAttrs.finalPackage;
+              man = lib.getOutput "man" finalAttrs.finalPackage;
             };
-          in
-          import ./ext.nix newSelf newSuper;
-
-        withPackages = postgresqlWithPackages {
-          inherit buildEnv lib makeBinaryWrapper;
-          postgresql = finalAttrs.finalPackage;
-        };
-
-        pg_config = buildPackages.callPackage ./pg_config.nix {
-          inherit (finalAttrs) finalPackage;
-          outputs = {
-            out = lib.getOutput "out" finalAttrs.finalPackage;
-            man = lib.getOutput "man" finalAttrs.finalPackage;
           };
-        };
 
-        tests = {
-          postgresql = nixosTests.postgresql.postgresql.passthru.override finalAttrs.finalPackage;
-          postgresql-replication = nixosTests.postgresql.postgresql-replication.passthru.override finalAttrs.finalPackage;
-          postgresql-tls-client-cert = nixosTests.postgresql.postgresql-tls-client-cert.passthru.override finalAttrs.finalPackage;
-          postgresql-wal-receiver = nixosTests.postgresql.postgresql-wal-receiver.passthru.override finalAttrs.finalPackage;
-          pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-        }
-        // lib.optionalAttrs jitSupport {
-          postgresql-jit = nixosTests.postgresql.postgresql-jit.passthru.override finalAttrs.finalPackage;
+          tests = {
+            postgresql = nixosTests.postgresql.postgresql.passthru.override finalAttrs.finalPackage;
+            postgresql-replication = nixosTests.postgresql.postgresql-replication.passthru.override finalAttrs.finalPackage;
+            postgresql-tls-client-cert = nixosTests.postgresql.postgresql-tls-client-cert.passthru.override finalAttrs.finalPackage;
+            postgresql-wal-receiver = nixosTests.postgresql.postgresql-wal-receiver.passthru.override finalAttrs.finalPackage;
+            pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+          }
+          // lib.optionalAttrs jitSupport {
+            postgresql-jit = nixosTests.postgresql.postgresql-jit.passthru.override finalAttrs.finalPackage;
+          };
         };
-      };
 
       meta = {
         homepage = "https://www.postgresql.org";
