From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/32] supermin: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:33 +0000
Message-ID: <483842.patch.aefc7acadd72@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/aefc7acadd72719cc41d1e14bb7ed4ab5c0835f1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/su/supermin/package.nix          | 49 +++++++++++++++++++
 .../tools/virtualization/supermin/default.nix | 49 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 49 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/su/supermin/package.nix
 delete mode 100644 pkgs/tools/virtualization/supermin/default.nix

diff --git a/pkgs/by-name/su/supermin/package.nix b/pkgs/by-name/su/supermin/package.nix
new file mode 100644
index 000000000000..e8f89bc8dc4d
--- /dev/null
+++ b/pkgs/by-name/su/supermin/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cpio,
+  e2fsprogs,
+  perl,
+  pkg-config,
+  ocaml-ng,
+  glibc,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "supermin";
+  version = "5.3.5";
+
+  src = fetchurl {
+    url = "https://download.libguestfs.org/supermin/${lib.versions.majorMinor finalAttrs.version}-development/supermin-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-0oLIHccG7+pGZIGhOfmwso0sHqagofV912GmvBG5nOI=";
+  };
+
+  nativeBuildInputs = [
+    cpio
+    e2fsprogs
+    perl
+    pkg-config
+  ]
+  ++ (with ocaml-ng.ocamlPackages_4_14; [
+    findlib
+    ocaml
+  ]);
+  buildInputs = lib.optionals stdenv.hostPlatform.isGnu [
+    glibc
+    glibc.static
+  ];
+
+  postPatch = ''
+    patchShebangs src/bin2c.pl
+  '';
+
+  meta = {
+    homepage = "https://libguestfs.org/supermin.1.html";
+    description = "Tool for creating and building supermin appliances";
+    maintainers = with lib.maintainers; [ qyliss ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "supermin";
+  };
+})
diff --git a/pkgs/tools/virtualization/supermin/default.nix b/pkgs/tools/virtualization/supermin/default.nix
deleted file mode 100644
index 6f7692bd97d2..000000000000
--- a/pkgs/tools/virtualization/supermin/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cpio,
-  e2fsprogs,
-  perl,
-  pkg-config,
-  ocamlPackages,
-  glibc,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "supermin";
-  version = "5.3.5";
-
-  src = fetchurl {
-    url = "https://download.libguestfs.org/supermin/${lib.versions.majorMinor finalAttrs.version}-development/supermin-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-0oLIHccG7+pGZIGhOfmwso0sHqagofV912GmvBG5nOI=";
-  };
-
-  nativeBuildInputs = [
-    cpio
-    e2fsprogs
-    perl
-    pkg-config
-  ]
-  ++ (with ocamlPackages; [
-    findlib
-    ocaml
-  ]);
-  buildInputs = lib.optionals stdenv.hostPlatform.isGnu [
-    glibc
-    glibc.static
-  ];
-
-  postPatch = ''
-    patchShebangs src/bin2c.pl
-  '';
-
-  meta = {
-    homepage = "https://libguestfs.org/supermin.1.html";
-    description = "Tool for creating and building supermin appliances";
-    maintainers = with lib.maintainers; [ qyliss ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    mainProgram = "supermin";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4f99dc65177..67e9fd205a71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1036,10 +1036,6 @@ with pkgs;
 
   shaperglot = with python3Packages; toPythonApplication shaperglot;
 
-  supermin = callPackage ../tools/virtualization/supermin {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   ufolint = with python3Packages; toPythonApplication ufolint;
 
   ventoy-full = ventoy.override {
