From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] knot-resolver*_6: move extraFeatures to the -manager part
Date: Sat, 06 Dec 2025 00:14:04 +0000
Message-ID: <468271.patch.4d2ff55ee641@nixpkgs.nixlore.dev>
In-Reply-To: <468271@nixpkgs.nixlore.dev>
References: <468271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468271/commits/4d2ff55ee641fa9660001ccdd771f2dc9dade289
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- reduces one layer of wrapper scripts
- reduces one layer of derivation in case of `extraFeatures = true`
- consequently overriding `extraFeatures = true` is simpler,
  and the nix code itself got simpler as well

(cherry picked from commit dd21a60a31b681c692554dc11c403da6b1f1e13b)
---
 .../services/networking/knot-resolver.nix     |  4 +-
 .../kn/knot-resolver-manager_6/package.nix    | 45 ++++++++++++++----
 pkgs/by-name/kn/knot-resolver_6/package.nix   | 46 ++-----------------
 3 files changed, 42 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
index acf3a74cd937..09a57a692cdc 100644
--- a/nixos/modules/services/networking/knot-resolver.nix
+++ b/nixos/modules/services/networking/knot-resolver.nix
@@ -36,10 +36,10 @@ in
         If you want to use knot-resolver 5, please use services.kresd.
       '';
     };
-    package = lib.mkPackageOption pkgs "knot-resolver-manager_6.knot-resolver" {
+    package = lib.mkPackageOption pkgs "knot-resolver-manager_6.kresd" { };
+    managerPackage = lib.mkPackageOption pkgs "knot-resolver-manager_6" {
       example = "knot-resolver_6.override { extraFeatures = true; }";
     };
-    managerPackage = lib.mkPackageOption pkgs "knot-resolver-manager_6" { };
     settings = lib.mkOption {
       type = lib.types.submodule {
         freeformType = (pkgs.formats.yaml { }).type;
diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index 3d3b4c89d326..52ce78356b56 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -1,15 +1,15 @@
 {
+  lib,
   knot-resolver_6,
   python3Packages,
-  extraFeatures ? false,
+  extraFeatures ? false, # catch-all if defaults aren't enough
 }:
 let
-  knot-resolver = knot-resolver_6.override { inherit extraFeatures; };
+  kresd = knot-resolver_6.finalPackage; # TODO: does the finalPackage help us?
 in
 python3Packages.buildPythonPackage {
   pname = "knot-resolver-manager_6";
-  inherit (knot-resolver) version;
-  inherit (knot-resolver.unwrapped) src;
+  inherit (kresd) version src;
   pyproject = true;
 
   patches = [
@@ -20,10 +20,8 @@ python3Packages.buildPythonPackage {
   ];
 
   # Propagate meson config from the C part to the python part.
-  # But the install-time etc differs from a sensible run-time etc.
   postPatch = ''
-    substitute '${knot-resolver.unwrapped.config_py}'/knot_resolver/constants.py ./python/knot_resolver/constants.py \
-      --replace-fail '${knot-resolver.unwrapped.out}/sbin' '${knot-resolver}/bin'
+    cp '${kresd.config_py}'/knot_resolver/constants.py ./python/knot_resolver/
   ''
   # On non-Linux let's simplify construction of the knot-resolver command line,
   # as it would break because of nixpkgs-specific wrapping of python packages.
@@ -47,6 +45,34 @@ python3Packages.buildPythonPackage {
     typing-extensions
   ];
 
+  # set up (additional) Lua dependencies
+  buildInputs =
+    with kresd.lua;
+    lib.optionals extraFeatures [
+      # For http module, prefill module, trust anchor bootstrap.
+      # It brings lots of deps; some are useful elsewhere (e.g. cqueues).
+      http
+      # used by policy.slice_randomize_psl()
+      psl
+    ];
+  makeWrapperArgs = [
+    "--set"
+    "LUA_PATH"
+    ''"$LUA_PATH"''
+    "--set"
+    "LUA_CPATH"
+    ''"$LUA_CPATH"''
+  ];
+  # basic test that the wrapping works
+  postCheck = lib.optionalString extraFeatures ''
+    makeWrapper '${kresd}/bin/kresd' ./kresd \
+      --set LUA_PATH  "$LUA_PATH" \
+      --set LUA_CPATH "$LUA_CPATH"
+    echo "Checking that 'http' module loads, i.e. lua search paths work:"
+    echo "modules.load('http')" > test-http.lua
+    echo -e 'quit()' | env -i ./kresd -a 127.0.0.1#53535 -c test-http.lua
+  '';
+
   doCheck = python3Packages.stdenv.isLinux; # maybe in future
   nativeCheckInputs = with python3Packages; [
     augeas
@@ -78,10 +104,11 @@ python3Packages.buildPythonPackage {
   ];
 
   passthru = {
-    inherit knot-resolver;
+    inherit kresd;
   };
 
-  meta = knot-resolver.meta // {
+  meta = kresd.meta // {
     mainProgram = "knot-resolver";
+    inherit (kresd.meta) description; # explicit to make e.g. `nix edit` point here
   };
 }
diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index 101ee57c46e0..524cc3443580 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -26,14 +26,12 @@
   cmocka,
   which,
   cacert,
-  extraFeatures ? false, # catch-all if defaults aren't enough
 }:
 let
-  result = if extraFeatures then wrapped-full else unwrapped;
-
   inherit (lib) optional optionals optionalString;
   lua = luajitPackages;
 
+  # TODO: we could cut the `let` short here, but it would de-indent everything.
   unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "knot-resolver_6";
     version = "6.0.17";
@@ -139,7 +137,8 @@ let
     '';
 
     passthru = {
-      unwrapped = finalAttrs.finalPackage;
+      inherit lua;
+      inherit (finalAttrs) finalPackage;
     };
 
     meta = with lib; {
@@ -155,42 +154,5 @@ let
     };
   });
 
-  wrapped-full =
-    runCommand unwrapped.name
-      {
-        nativeBuildInputs = [ makeWrapper ];
-        buildInputs = with luajitPackages; [
-          # For http module, prefill module, trust anchor bootstrap.
-          # It brings lots of deps; some are useful elsewhere (e.g. cqueues).
-          http
-          # used by policy.slice_randomize_psl()
-          psl
-        ];
-        preferLocalBuild = true;
-        allowSubstitutes = false;
-        inherit (unwrapped) version meta;
-        passthru = {
-          inherit unwrapped;
-        };
-      }
-      (
-        ''
-          mkdir -p "$out"/bin
-          makeWrapper '${unwrapped}/bin/kresd' "$out"/bin/kresd \
-            --set LUA_PATH  "$LUA_PATH" \
-            --set LUA_CPATH "$LUA_CPATH"
-
-          ln -sr '${unwrapped}/bin/kres-cache-gc' "$out"/bin/
-          ln -sr '${unwrapped}/share' "$out"/
-          ln -sr '${unwrapped}/lib'   "$out"/ # useful in NixOS service
-          ln -sr "$out"/{bin,sbin}
-        ''
-        + lib.optionalString unwrapped.doInstallCheck ''
-          echo "Checking that 'http' module loads, i.e. lua search paths work:"
-          echo "modules.load('http')" > test-http.lua
-          echo -e 'quit()' | env -i "$out"/bin/kresd -a 127.0.0.1#53535 -c test-http.lua
-        ''
-      );
-
 in
-result
+unwrapped
