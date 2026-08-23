From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.pythonMetadataCheckHook: skip only version comparison for unstable version
Date: Sun, 23 Aug 2026 23:50:38 +0000
Message-ID: <555900.patch.6612bf03f48e@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/6612bf03f48e4f6e00e9e88231075c7659141cec
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way we still compare the pname to the name in METADATA.
---
 .../python-metadata-check-hook-compare.py     | 24 +++++++++----------
 .../python/mk-python-derivation.nix           |  1 -
 2 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-compare.py b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-compare.py
index 09de970cbd4c..1bc378a3c449 100644
--- a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-compare.py
+++ b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-compare.py
@@ -6,16 +6,16 @@ derivation_pname = argv[1]
 derivation_version = argv[2]
 metadata_version = argv[3]
 
+if 'unstable-' not in derivation_version:
+    try:
+        parse(derivation_version)
+    except InvalidVersion as e:
+        print(e)
+        print('Make sure you follow https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning.')
+        exit(1)
 
-try:
-    parse(derivation_version)
-except InvalidVersion as e:
-    print(e)
-    print('Make sure you follow https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning.')
-    exit(1)
-
-if Version(derivation_version) != Version(metadata_version):
-    print(f"The '{derivation_pname}' derivation has version '{derivation_version}' but .dist-info/METADATA specifies version '{metadata_version}'.")
-    print('This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.')
-    print("Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.")
-    exit(1)
+    if Version(derivation_version) != Version(metadata_version):
+        print(f"The '{derivation_pname}' derivation has version '{derivation_version}' but .dist-info/METADATA specifies version '{metadata_version}'.")
+        print('This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.')
+        print("Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.")
+        exit(1)
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 387f97ccd072..085ad135fe09 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -370,7 +370,6 @@ lib.extendMkDerivation {
             && isPythonModule finalAttrs.passthru
             # METADATA is unlikely to be correct if pyproject is false or null.
             && pyproject == true
-            && !lib.hasInfix "unstable-" finalAttrs.version
             && !isBootstrapPackage
           )
           [
