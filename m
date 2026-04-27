From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] bzip2_1_1: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:12 +0000
Message-ID: <514031.patch.fd7993515c12@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/fd7993515c126ca7c2453bc4d788572dc8e4594c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bz/bzip2_1_1/package.nix | 55 +++++++++++++++++++++++++++
 pkgs/tools/compression/bzip2/1_1.nix  | 55 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 55 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/bz/bzip2_1_1/package.nix
 delete mode 100644 pkgs/tools/compression/bzip2/1_1.nix

diff --git a/pkgs/by-name/bz/bzip2_1_1/package.nix b/pkgs/by-name/bz/bzip2_1_1/package.nix
new file mode 100644
index 000000000000..d6ff290fd1a4
--- /dev/null
+++ b/pkgs/by-name/bz/bzip2_1_1/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  python3,
+  ninja,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bzip2-unstable";
+  version = "2020-08-11";
+
+  src = fetchFromGitLab {
+    owner = "federicomenaquintero";
+    repo = "bzip2";
+    rev = "15255b553e7c095fb7a26d4dc5819a11352ebba1";
+    hash = "sha256-BAyz35D62LWi47B/gNcCSKpdaECHBGSpt21vtnk3fKs=";
+  };
+
+  postPatch = ''
+    patchShebangs install_links.py
+  '';
+
+  nativeBuildInputs = [
+    meson
+    python3
+    ninja
+  ];
+
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+    "man"
+  ];
+
+  mesonFlags = [
+    "-Ddocs=disabled"
+  ];
+
+  strictDeps = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "High-quality data compression program";
+    homepage = "https://gitlab.com/federicomenaquintero/bzip2";
+    license = lib.licenses.bzip2;
+    pkgConfigModules = [ "bz2" ];
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/tools/compression/bzip2/1_1.nix b/pkgs/tools/compression/bzip2/1_1.nix
deleted file mode 100644
index d6ff290fd1a4..000000000000
--- a/pkgs/tools/compression/bzip2/1_1.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  meson,
-  python3,
-  ninja,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bzip2-unstable";
-  version = "2020-08-11";
-
-  src = fetchFromGitLab {
-    owner = "federicomenaquintero";
-    repo = "bzip2";
-    rev = "15255b553e7c095fb7a26d4dc5819a11352ebba1";
-    hash = "sha256-BAyz35D62LWi47B/gNcCSKpdaECHBGSpt21vtnk3fKs=";
-  };
-
-  postPatch = ''
-    patchShebangs install_links.py
-  '';
-
-  nativeBuildInputs = [
-    meson
-    python3
-    ninja
-  ];
-
-  outputs = [
-    "bin"
-    "dev"
-    "out"
-    "man"
-  ];
-
-  mesonFlags = [
-    "-Ddocs=disabled"
-  ];
-
-  strictDeps = true;
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    description = "High-quality data compression program";
-    homepage = "https://gitlab.com/federicomenaquintero/bzip2";
-    license = lib.licenses.bzip2;
-    pkgConfigModules = [ "bz2" ];
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11a889174ee6..a7179cf8dd4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1891,8 +1891,6 @@ with pkgs;
 
   bzip2 = callPackage ../tools/compression/bzip2 { };
 
-  bzip2_1_1 = callPackage ../tools/compression/bzip2/1_1.nix { };
-
   davix-copy = davix.override { enableThirdPartyCopy = true; };
 
   libceph = ceph.lib;
