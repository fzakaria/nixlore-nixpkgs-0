From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3: patch bundled pip
Date: Thu, 29 Oct 2026 23:24:47 +0000
Message-ID: <580722.patch.aff1c45de92b@nixpkgs.nixlore.dev>
In-Reply-To: <580722@nixpkgs.nixlore.dev>
References: <580722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580722/commits/aff1c45de92b5aec8cdd131d69edbb2547b6f48d
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ensurepip bundles pip. Patch pip's certifi.

When zlib is not available (withMinimalDeps) ensurepip will allways
fails since it can not unpack the pip wheel. Just remove enusrepip since
it can not work.
---
 .../interpreters/python/cpython/default.nix   | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 81d7d51857f3..21909ecf709c 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -749,6 +749,31 @@ stdenv.mkDerivation (finalAttrs: {
 
       echo linking DLLs for python’s compiled librairies
       linkDLLsInfolder $out/lib/python*/lib-dynload/
+    ''
+    + optionalString (!withMinimalDeps) ''
+      mkdir pip-patch
+      cd pip-patch
+
+      ${pythonOnBuildForHostInterpreter} -m zipfile -e $out/lib/${libPrefix}/ensurepip/_bundled/pip-*.whl .
+
+      substituteInPlace pip/_vendor/certifi/core.py \
+        --replace-fail '"pip._vendor.certifi"' '"certifi"'
+      patch pip/_vendor/certifi/core.py ${../../../python-modules/certifi/env.patch}
+      substituteInPlace pip/_vendor/certifi/core.py \
+        --replace-fail '"certifi"' '"pip._vendor.certifi"'
+
+      # remove cacert.pem since we cannot replace it with packaged alternative
+      # cacert depends on python
+      rm pip/_vendor/certifi/cacert.pem
+
+      ${pythonOnBuildForHostInterpreter} -m zipfile -c $out/lib/${libPrefix}/ensurepip/_bundled/pip-*.whl *
+
+      cd ..
+    ''
+    + optionalString withMinimalDeps ''
+      # ensurepip won't work because zlib is not linked
+      # this ensures we do not put a foreign ca store in our system
+      rm -r $out/lib/${libPrefix}/ensurepip
     '';
 
   preFixup = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
