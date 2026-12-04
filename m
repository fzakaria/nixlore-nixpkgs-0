From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.grain: fix darwin build
Date: Fri, 04 Dec 2026 15:07:23 +0000
Message-ID: <597535.patch.ca87832645f9@nixpkgs.nixlore.dev>
In-Reply-To: <597535@nixpkgs.nixlore.dev>
References: <597535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597535/commits/ca87832645f9c1e133421983e8fef1fda8cdc4e3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/grain/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/grain/default.nix b/pkgs/development/python-modules/grain/default.nix
index bdf1cb7acbae..391320793967 100644
--- a/pkgs/development/python-modules/grain/default.nix
+++ b/pkgs/development/python-modules/grain/default.nix
@@ -43,6 +43,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ZP08rQM9zUvShb2Gvz3V/lcOj2Yi3qx/JRYXF7Tvt8U=";
   };
 
+  # On case-insensitive filesystems, the bazel BUILD file prevents setuptools from creating `build/`
+  postPatch = ''
+    rm BUILD
+  '';
+
   build-system = [
     grpcio-tools
     pybind11
@@ -99,6 +104,9 @@ buildPythonPackage (finalAttrs: {
     "test_execution_summary_with_no_logging"
   ];
 
+  # profiler_test binds local ports
+  __darwinAllowLocalNetworking = true;
+
   # Upstream sets these per bazel test target
   env = {
     EXPECTED_FRAMEWORK = "jax";
@@ -106,6 +114,9 @@ buildPythonPackage (finalAttrs: {
   };
 
   pytestFlags = [
+    # Otherwise, rootdir defaults to the common ancestor of the build dir and $out, and pytest may
+    # crawl /nix/store (not permitted by the darwin sandbox)
+    "--rootdir=${placeholder "out"}/${python.sitePackages}"
     "-pno:cacheprovider"
     "-opython_files=*_test.py"
     # Prevent test dirs from being prepended to sys.path: grain/_src/python/ipc/queue.py would
