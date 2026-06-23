From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.nanoarrow: base upon top-level nanoarrow
Date: Tue, 23 Jun 2026 16:04:52 +0000
Message-ID: <534632.patch.b0492b791bf0@nixpkgs.nixlore.dev>
In-Reply-To: <534632@nixpkgs.nixlore.dev>
References: <534632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534632/commits/b0492b791bf032791031d1c1ef3c5f0850cc1a5a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nanoarrow/default.nix      | 47 +++++--------------
 pkgs/top-level/python-packages.nix            |  5 +-
 2 files changed, 16 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/nanoarrow/default.nix b/pkgs/development/python-modules/nanoarrow/default.nix
index 7993c3e2668e..29e3d8e311a9 100644
--- a/pkgs/development/python-modules/nanoarrow/default.nix
+++ b/pkgs/development/python-modules/nanoarrow/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  nanoarrow-c,
 
   # build-system
   cython,
@@ -18,39 +18,15 @@
   pytestCheckHook,
 }:
 
-let
-  # Nanoarrow requires a specific post-0.6.1 flatcc commit that adds `_with_size` API variants not
-  # present in the upstream 0.6.1 release.
-  flatcc-src = fetchFromGitHub {
-    owner = "dvidelabs";
-    repo = "flatcc";
-    rev = "fd3c4ae5cd39f0651eda6a3a1a374278070135d6";
-    hash = "sha256-8MqazKuwfFWVJ/yjT5fNrRzexFQ2ky4YTcZqOYjk9Qc=";
-  };
-in
 buildPythonPackage (finalAttrs: {
-  pname = "nanoarrow";
-  version = "0.8.0";
+  inherit (nanoarrow-c)
+    pname
+    version
+    src
+    postPatch
+    ;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "apache";
-    repo = "arrow-nanoarrow";
-    tag = "apache-arrow-nanoarrow-${finalAttrs.version}";
-    hash = "sha256-1iLbT1eeyZaoB75uYTgg4qns+C7b4DErqMwJ9nQPRls=";
-  };
-
-  # Pre-populate the meson subproject with the flatcc source so meson doesn't try to download it.
-  # The wrap's patch_directory overlay (meson.build) must also be applied.
-  postPatch =
-    let
-      flatcc-src-dest = "subprojects/flatcc-${flatcc-src.rev}";
-    in
-    ''
-      cp -r --no-preserve=mode ${flatcc-src} ${flatcc-src-dest}
-      cp subprojects/packagefiles/flatcc/meson.build ${flatcc-src-dest}/
-    '';
-
   sourceRoot = "${finalAttrs.src.name}/python";
 
   build-system = [
@@ -79,11 +55,12 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  meta = {
+  meta = nanoarrow-c.meta // {
     description = "Python bindings to the nanoarrow C library";
     homepage = "https://github.com/apache/arrow-nanoarrow/tree/main/python";
-    changelog = "https://github.com/apache/arrow-nanoarrow/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      doronbehar
+    ];
   };
 })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ea463c91d272..e76e16fe9b95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11132,7 +11132,10 @@ self: super: with self; {
 
   nampa = callPackage ../development/python-modules/nampa { };
 
-  nanoarrow = callPackage ../development/python-modules/nanoarrow { zstd-c = pkgs.zstd; };
+  nanoarrow = callPackage ../development/python-modules/nanoarrow {
+    zstd-c = pkgs.zstd;
+    nanoarrow-c = pkgs.nanoarrow;
+  };
 
   nanobind = callPackage ../development/python-modules/nanobind { };
 
