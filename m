From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/37] php/buildPecl: use `lib.extendMkDerivation`
Date: Thu, 19 Nov 2026 17:43:20 +0000
Message-ID: <590531.patch.b3c472941867@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/b3c472941867e33275b31e5349cbdb1f7309e26b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/build-pecl.nix | 124 ++++++++++++++------------
 1 file changed, 65 insertions(+), 59 deletions(-)

diff --git a/pkgs/build-support/php/build-pecl.nix b/pkgs/build-support/php/build-pecl.nix
index 808adcd65129..eaaf2b109fcf 100644
--- a/pkgs/build-support/php/build-pecl.nix
+++ b/pkgs/build-support/php/build-pecl.nix
@@ -8,72 +8,78 @@
   nix-update-script,
 }:
 
-{
-  pname,
-  version,
-  internalDeps ? [ ],
-  peclDeps ? [ ],
-  buildInputs ? [ ],
-  nativeBuildInputs ? [ ],
-  postPhpize ? "",
-  makeFlags ? [ ],
-  src ? fetchurl (
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+  excludeDrvArgNames = [
+    "internalDeps"
+    "peclDeps"
+    "postPhpize"
+  ];
+  extendDrvArgs =
+    finalAttrs:
     {
-      url = "https://pecl.php.net/get/${pname}-${version}.tgz";
-    }
-    // lib.filterAttrs (
-      attrName: _:
-      lib.elem attrName [
-        "sha256"
-        "hash"
-      ]
-    ) args
-  ),
-  passthru ? { },
-  ...
-}@args:
-
-stdenv.mkDerivation (
-  args
-  // {
-    name = "php-${pname}-${version}";
-    extensionName = pname;
+      pname,
+      version,
+      internalDeps ? [ ],
+      peclDeps ? [ ],
+      buildInputs ? [ ],
+      nativeBuildInputs ? [ ],
+      postPhpize ? "",
+      makeFlags ? [ ],
+      src ? fetchurl (
+        {
+          url = "https://pecl.php.net/get/${pname}-${version}.tgz";
+        }
+        // lib.filterAttrs (
+          attrName: _:
+          lib.elem attrName [
+            "sha256"
+            "hash"
+          ]
+        ) args
+      ),
+      passthru ? { },
+      ...
+    }@args:
+    {
+      name = "php-${pname}-${finalAttrs.version}";
+      extensionName = pname;
 
-    inherit src;
+      inherit src;
 
-    strictDeps = true;
-    nativeBuildInputs = [
-      php
-      autoreconfHook
-      re2c
-    ]
-    ++ nativeBuildInputs;
-    buildInputs = [ php ] ++ peclDeps ++ buildInputs;
+      strictDeps = true;
+      nativeBuildInputs = [
+        php
+        autoreconfHook
+        re2c
+      ]
+      ++ nativeBuildInputs;
+      buildInputs = [ php ] ++ peclDeps ++ buildInputs;
 
-    makeFlags = [ "EXTENSION_DIR=$(out)/lib/php/extensions" ] ++ makeFlags;
+      makeFlags = [ "EXTENSION_DIR=$(out)/lib/php/extensions" ] ++ makeFlags;
 
-    autoreconfPhase = ''
-      phpize
-      ${postPhpize}
-      ${lib.concatMapStringsSep "\n" (
-        dep: "mkdir -p ext; ln -s ${dep.dev}/include ext/${dep.extensionName}"
-      ) internalDeps}
-    '';
+      autoreconfPhase = ''
+        phpize
+        ${postPhpize}
+        ${lib.concatMapStringsSep "\n" (
+          dep: "mkdir -p ext; ln -s ${dep.dev}/include ext/${dep.extensionName}"
+        ) internalDeps}
+      '';
 
-    checkPhase = ''
-      runHook preCheck
+      checkPhase = ''
+        runHook preCheck
 
-      NO_INTERACTON=yes make test TESTS="--show-diff"
+        NO_INTERACTON=yes make test TESTS="--show-diff"
 
-      runHook postCheck
-    '';
+        runHook postCheck
+      '';
 
-    passthru = passthru // {
-      # These flags were introduced for `nix-update` so that it can update
-      # PHP extensions correctly.
-      # See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
-      isPhpExtension = true;
-      updateScript = passthru.updateScript or (nix-update-script { });
+      passthru = passthru // {
+        # These flags were introduced for `nix-update` so that it can update
+        # PHP extensions correctly.
+        # See the corresponding PR: https://github.com/Mic92/nix-update/pull/123
+        isPhpExtension = true;
+        updateScript = passthru.updateScript or (nix-update-script { });
+      };
     };
-  }
-)
+}
