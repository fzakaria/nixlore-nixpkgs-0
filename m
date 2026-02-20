From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3.pkgs.zarr: add full passthru.optional-dependencies
Date: Fri, 20 Feb 2026 14:07:36 +0000
Message-ID: <492477.patch.a196f4588f6d@nixpkgs.nixlore.dev>
In-Reply-To: <492477@nixpkgs.nixlore.dev>
References: <492477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492477/commits/a196f4588f6d2b1d310ee613f209ab0cf56290de
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zarr/default.nix           | 95 ++++++++++++++++++-
 1 file changed, 92 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index f019a0156ddf..872d764174c8 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -14,12 +14,42 @@
   packaging,
   typing-extensions,
 
-  # tests
-  hypothesis,
+  # optional-dependencies
+  # remote
+  fsspec,
+  obstore ? null, # TODO: Package
+  # gpu
+  cupy,
+  # test
+  pytestCheckHook,
   pytest-asyncio,
+  pytest-cov,
+  pytest-accept ? null, # TODO: Package
+  rich,
+  mypy,
+  hypothesis,
   pytest-xdist,
-  pytestCheckHook,
   tomlkit,
+  uv,
+  # remote_tests
+  botocore,
+  s3fs,
+  moto,
+  requests,
+  # optional
+  universal-pathlib,
+  # docs
+  sphinx,
+  sphinx-autobuild,
+  sphinx-autoapi,
+  sphinx-design,
+  sphinx-issues,
+  sphinx-copybutton,
+  sphinx-reredirects,
+  pydata-sphinx-theme,
+  numpydoc,
+  towncrier,
+  astroid,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -48,6 +78,65 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ numcodecs.optional-dependencies.crc32c;
 
+  passthru = {
+    optional-dependencies = {
+      remote = [
+        fsspec
+        obstore
+      ];
+      gpu = [
+        cupy
+      ];
+      # Development extras
+      test = [
+        #pytest
+        pytest-asyncio
+        pytest-cov
+        pytest-accept
+        rich
+        mypy
+        hypothesis
+        # From some reason the existence of pytest-xdist makes the tests fail
+        # depending on $NIX_BUILD_CORES
+        #pytest-xdist
+        packaging
+        tomlkit
+        uv
+      ];
+      remote_tests = [
+        botocore
+        s3fs
+        moto
+        requests
+      ]
+      ++ moto.optional-dependencies.server
+      ++ moto.optional-dependencies.s3;
+      optional = [
+        rich
+        universal-pathlib
+      ];
+      docs = [
+        # Doc building
+        sphinx
+        sphinx-autobuild
+        sphinx-autoapi
+        sphinx-design
+        sphinx-issues
+        sphinx-copybutton
+        sphinx-reredirects
+        pydata-sphinx-theme
+        numpydoc
+        towncrier # Changelog generation
+        # Optional dependencies to run examples
+        rich
+        s3fs
+        astroid
+        #pytest
+      ]
+      ++ numcodecs.optional-dependencies.msgpack;
+    };
+  };
+
   nativeCheckInputs = [
     hypothesis
     pytest-asyncio
