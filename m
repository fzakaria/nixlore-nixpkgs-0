From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/36] tcl: use finalAttrs, --replace-fail, use let binding instead of rec
Date: Mon, 10 Aug 2026 13:22:50 +0000
Message-ID: <551143.patch.8f39f938d630@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/8f39f938d630e18b205f673236b7e5d670b869d8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big diff mostly caused by whitespace changes induced by nixfmt
---
 pkgs/development/interpreters/tcl/generic.nix | 83 ++++++++++---------
 1 file changed, 43 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index a23d918596d0..ef49871fc3f3 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -18,7 +18,7 @@
 }:
 
 let
-  baseInterp = stdenv.mkDerivation rec {
+  baseInterp = stdenv.mkDerivation (finalAttrs: {
     pname = "tcl";
     inherit version src;
 
@@ -31,10 +31,10 @@ let
 
     postPatch = ''
       substituteInPlace library/clock.tcl \
-        --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo" \
-        --replace "/usr/share/lib/zoneinfo" "" \
-        --replace "/usr/lib/zoneinfo" "" \
-        --replace "/usr/local/etc/zoneinfo" ""
+        --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo" \
+        --replace-fail "/usr/share/lib/zoneinfo" "" \
+        --replace-fail "/usr/lib/zoneinfo" "" \
+        --replace-fail "/usr/local/etc/zoneinfo" ""
     ''
     + extraPatch;
 
@@ -139,41 +139,44 @@ let
       maintainers = with lib.maintainers; [ agbrooks ];
     };
 
-    passthru = rec {
-      inherit release version;
-      isTcl9 = lib.versions.major version == "9";
-      libPrefix = "tcl${release}";
-      libdir = "lib/${libPrefix}";
-      tclPackageHook = callPackage (
-        { buildPackages }:
-        makeSetupHook {
-          name = "tcl-package-hook";
-          propagatedBuildInputs = [ buildPackages.makeBinaryWrapper ];
-          meta = {
-            inherit (meta) maintainers platforms;
-            license = lib.licenses.mit;
-          };
-        } ./tcl-package-hook.sh
-      ) { };
-      tclRequiresCheckHook = callPackage (
-        { buildPackages }:
-        makeSetupHook {
-          name = "tcl-requires-check-hook";
-          propagatedBuildInputs = [ buildPackages.makeBinaryWrapper ];
-          meta = {
-            inherit (meta) maintainers platforms;
-            license = lib.licenses.mit;
-          };
-        } ./tcl-requires-check-hook.sh
-      ) { };
-      # verify that Tcl's clock library can access tzdata
-      tests.tzdata = runCommand "${pname}-test-tzdata" { } ''
-        ${baseInterp}/bin/tclsh <(echo "set t [clock scan {2004-10-30 05:00:00} \
-                                      -format {%Y-%m-%d %H:%M:%S} \
-                                      -timezone :America/New_York]") > $out
-      '';
-    };
-  };
+    passthru =
+      let
+        libPrefix = "tcl${release}";
+      in
+      {
+        inherit release version libPrefix;
+        isTcl9 = lib.versions.major version == "9";
+        libdir = "lib/${libPrefix}";
+        tclPackageHook = callPackage (
+          { buildPackages }:
+          makeSetupHook {
+            name = "tcl-package-hook";
+            propagatedBuildInputs = [ buildPackages.makeBinaryWrapper ];
+            meta = {
+              inherit (finalAttrs.meta) maintainers platforms;
+              license = lib.licenses.mit;
+            };
+          } ./tcl-package-hook.sh
+        ) { };
+        tclRequiresCheckHook = callPackage (
+          { buildPackages }:
+          makeSetupHook {
+            name = "tcl-requires-check-hook";
+            propagatedBuildInputs = [ buildPackages.makeBinaryWrapper ];
+            meta = {
+              inherit (finalAttrs.meta) maintainers platforms;
+              license = lib.licenses.mit;
+            };
+          } ./tcl-requires-check-hook.sh
+        ) { };
+        # verify that Tcl's clock library can access tzdata
+        tests.tzdata = runCommand "${finalAttrs.pname}-test-tzdata" { } ''
+          ${baseInterp}/bin/tclsh <(echo "set t [clock scan {2004-10-30 05:00:00} \
+                                        -format {%Y-%m-%d %H:%M:%S} \
+                                        -timezone :America/New_York]") > $out
+        '';
+      };
+  });
 
   mkTclDerivation = callPackage ./mk-tcl-derivation.nix { tcl = baseInterp; };
 
