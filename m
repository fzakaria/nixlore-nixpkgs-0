From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdl: 2.7.1 -> 2.8
Date: Fri, 11 Sep 2026 03:01:33 +0000
Message-ID: <562101.patch.8f0921fdd601@nixpkgs.nixlore.dev>
In-Reply-To: <562101@nixpkgs.nixlore.dev>
References: <562101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562101/commits/8f0921fdd60106cf680c582b8edfcbafdcdb2ddb
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdl/package.nix | 33 +++++++++++++++------------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index 84d97af3948b..844c4603ffc8 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -2,12 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   meson,
   pkg-config,
   libxml2,
   libusb1,
   libzip,
+  nbdkit,
+  zip,
   cmocka,
   ninja,
   versionCheckHook,
@@ -16,50 +17,46 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qdl";
-  version = "2.7.1";
+  version = "2.8";
 
   __structuredAttrs = true;
+
   strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "linux-msm";
     repo = "qdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r7DVfuTjuhkhLCXJdgzLuh34nIsoEroGzIaFQJ3oHAA=";
+    hash = "sha256-ysL9tO1GKvzphxezMspGMW8kkUNGHHspA1YU+v5HA/A=";
   };
 
-  patches = [
-    # allow VERSION to be overridden, will land in 2.8
-    (fetchpatch2 {
-      url = "https://github.com/linux-msm/qdl/commit/6f8700ed81b3614baa12786a9845c9abeab1e178.patch";
-      hash = "sha256-fDC34Wq4MadDDLHVQ5zuRKE2zD2dOMTU8EGINcJTYuI=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     pkg-config
-    cmocka
     ninja
   ];
   buildInputs = [
     libxml2
     libusb1
     libzip
+    nbdkit
+  ];
+  checkInputs = [
+    cmocka
+  ];
+  nativeCheckInputs = [
+    zip
   ];
 
   mesonFlags = [
     "--prefix=${placeholder "out"}"
-    "-DVERSION=${finalAttrs.src.rev}"
-
-    # Tests currently fail to link but seem rather new
-    # https://github.com/linux-msm/qdl/issues/260
-    # test_contents_selectors.c:(.text+0x234e): undefined reference to `firehose_alloc_op'
-    "-Dtests=disabled"
+    "-DVERSION=${finalAttrs.version}"
   ];
 
   enableParallelBuilding = true;
 
+  doCheck = true;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
