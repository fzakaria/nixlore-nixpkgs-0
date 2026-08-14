From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixl: 1.3.2 -> 1.4.0
Date: Fri, 14 Aug 2026 06:01:56 +0000
Message-ID: <552533.patch.a1dd6c38fab4@nixpkgs.nixlore.dev>
In-Reply-To: <552533@nixpkgs.nixlore.dev>
References: <552533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552533/commits/a1dd6c38fab44d9cf1bdf2c5e7839ab1902fd45d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ai-dynamo/nixl/compare/v1.3.2...v1.4.0

Changelog: https://github.com/ai-dynamo/nixl/releases/tag/v1.4.0
---
 pkgs/by-name/ni/nixl/package.nix                 | 15 ++-------------
 pkgs/development/python-modules/nixl/default.nix |  9 +++++++--
 2 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ni/nixl/package.nix b/pkgs/by-name/ni/nixl/package.nix
index 74e914163b61..c99b83dafabe 100644
--- a/pkgs/by-name/ni/nixl/package.nix
+++ b/pkgs/by-name/ni/nixl/package.nix
@@ -36,7 +36,7 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "nixl";
-  version = "1.3.2";
+  version = "1.4.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -45,7 +45,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "ai-dynamo";
     repo = "nixl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aSZ9kiEAQlVFW3+XJih5Ujk1mxOvaepX19u3Xfz4iSg=";
+    hash = "sha256-fOtPutRgKscP396J0Rh6V9PIQ+LsE7h71vtduviHvWI=";
   };
 
   postPatch =
@@ -64,17 +64,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       substituteInPlace src/plugins/ucx/ucx_backend.cpp \
         --replace-fail 'io_->post(' 'asio::post(*io_, '
     ''
-    # Fix UB: explicit destructor call on lock_guard (GCC 15 -Werror=maybe-uninitialized)
-    # Replace lock_guard + manual destructor with unique_lock + unlock()
-    + ''
-      substituteInPlace src/plugins/libfabric/libfabric_backend.cpp \
-        --replace-fail \
-          'std::lock_guard<std::mutex> lock(connection_state_mutex_);' \
-          'std::unique_lock<std::mutex> lock(connection_state_mutex_);' \
-        --replace-fail \
-          'lock.~lock_guard();' \
-          'lock.unlock();'
-    ''
     # Fix GDS plugin: Nix uses lib/ not lib64/
     + ''
       substituteInPlace src/plugins/cuda_gds/meson.build src/plugins/gds_mt/meson.build \
diff --git a/pkgs/development/python-modules/nixl/default.nix b/pkgs/development/python-modules/nixl/default.nix
index 9430aa850c5e..0fcf38c6ec4c 100644
--- a/pkgs/development/python-modules/nixl/default.nix
+++ b/pkgs/development/python-modules/nixl/default.nix
@@ -63,13 +63,18 @@ buildPythonPackage.override { inherit (nixl) stdenv; } (finalAttrs: {
     torch
   ];
 
-  # Install the `nixl` shim module (re-exports nixl_cu{12,13}).
-  # Upstream builds this as a separate wheel via `uv build` (nixl-meta), but that doesn't work in
+  # Install the `nixl` shim module (re-exports nixl_cu{12,13}) along with its `nixl_meta_utils`
+  # helper.
+  # Upstream builds these as a separate wheel via `uv build` (nixl-meta), but that doesn't work in
   # the sandbox.
   postInstall = ''
     install -Dm644 \
       src/bindings/python/nixl-meta/nixl/__init__.py \
       "$out/${python.sitePackages}/nixl/__init__.py"
+
+    install -Dm644 \
+      src/bindings/python/nixl-meta/nixl_meta_utils.py \
+      "$out/${python.sitePackages}/nixl_meta_utils.py"
   '';
 
   pythonImportsCheck = [
