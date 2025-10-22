From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] buildPython*: handle `stdenv` that slips passed `overrideStdenvCompat`
Date: Wed, 22 Oct 2025 02:49:06 +0000
Message-ID: <454428.patch.e4eada8e47dc@nixpkgs.nixlore.dev>
In-Reply-To: <454428@nixpkgs.nixlore.dev>
References: <454428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454428/commits/e4eada8e47dce0dcb88398ed58f9c77719201fc5
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using fixed-point-args, we cannot detect `stdenv` in
`overrideStdenvCompat`. In that scenario, it can only be detected by
inspecting the final package.

If the final package has a "requested" stdenv different from its actual
stdenv, then we override and reapply.

`overrideStdenvCompat` is kept so that the more common scenario is more
efficient.
---
 .../interpreters/python/mk-python-derivation.nix |  6 +++++-
 .../interpreters/python/python-packages-base.nix | 16 +++++++++++++++-
 .../python/python2/mk-python-derivation.nix      |  6 +++++-
 3 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index f737810ca655..03e501ba7cbc 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -420,7 +420,11 @@ lib.extendMkDerivation {
       // {
         updateScript = nix-update-script { };
       }
-      // attrs.passthru or { };
+      // attrs.passthru or { }
+      // lib.optionalAttrs (attrs ? stdenv) {
+        # Preserve requested stdenv for backwards compatibility
+        __stdenv = attrs.stdenv;
+      };
 
       meta = {
         # default to python's platforms
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index 2f291bdbdb1e..348369c8289b 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -20,9 +20,23 @@ let
       origArgs:
       let
         result = f origArgs;
+        # If a stdenv is requested using the deprecated method of e.g., `buildPythonPackage { stdenv }`
+        # we need to override and reapply with that stdenv
+        result' =
+          lib.warnIf (result ? __stdenv && lib.oldestSupportedReleaseIsAtLeast 2511)
+            ''
+              Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
+                buildPythonPackage.override { stdenv = customStdenv; } { }
+            ''
+            (
+              if result ? __stdenv && result.__stdenv != result.stdenv then
+                f.override { stdenv = result.__stdenv; } origArgs
+              else
+                result
+            );
         extendArgs = newArgs: lib.extends (lib.toExtension newArgs) (lib.toFunction origArgs);
       in
-      result
+      result'
       // {
         overridePythonAttrs =
           newArgs:
diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 5bd29a67cee8..826c643eb0f1 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -291,7 +291,11 @@ lib.extendMkDerivation {
             filename
           ];
       }
-      // passthru;
+      // passthru
+      // lib.optionalAttrs (attrs ? stdenv) {
+        # Preserve requested stdenv for backwards compatibility
+        __stdenv = attrs.stdenv;
+      };
     }
     // lib.optionalAttrs (attrs ? checkPhase) {
       # If given use the specified checkPhase, otherwise use the setup hook.
