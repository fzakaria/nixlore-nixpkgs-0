From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] disorderfs: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:26 +0000
Message-ID: <483842.patch.ddee5b38d425@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/ddee5b38d42564541f817ab7adef64b95788629f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/di/disorderfs/package.nix        | 39 +++++++++++++++++++
 pkgs/tools/filesystems/disorderfs/default.nix | 39 -------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 39 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/di/disorderfs/package.nix
 delete mode 100644 pkgs/tools/filesystems/disorderfs/default.nix

diff --git a/pkgs/by-name/di/disorderfs/package.nix b/pkgs/by-name/di/disorderfs/package.nix
new file mode 100644
index 000000000000..960a451763af
--- /dev/null
+++ b/pkgs/by-name/di/disorderfs/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  fuse,
+  attr,
+  asciidoc-full,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "disorderfs";
+  version = "0.5.11";
+
+  src = fetchurl {
+    url = "http://http.debian.net/debian/pool/main/d/disorderfs/disorderfs_${version}.orig.tar.bz2";
+    sha256 = "sha256-KqAMKVUykCgVdNyjacZjpVXqVdeob76v0iOuSd4TNIY=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    asciidoc-full
+  ];
+
+  buildInputs = [
+    fuse
+    attr
+  ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Overlay FUSE filesystem that introduces non-determinism into filesystem metadata";
+    mainProgram = "disorderfs";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pSub ];
+  };
+}
diff --git a/pkgs/tools/filesystems/disorderfs/default.nix b/pkgs/tools/filesystems/disorderfs/default.nix
deleted file mode 100644
index e15225bc89de..000000000000
--- a/pkgs/tools/filesystems/disorderfs/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  fuse,
-  attr,
-  asciidoc,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "disorderfs";
-  version = "0.5.11";
-
-  src = fetchurl {
-    url = "http://http.debian.net/debian/pool/main/d/disorderfs/disorderfs_${version}.orig.tar.bz2";
-    sha256 = "sha256-KqAMKVUykCgVdNyjacZjpVXqVdeob76v0iOuSd4TNIY=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    asciidoc
-  ];
-
-  buildInputs = [
-    fuse
-    attr
-  ];
-
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
-    description = "Overlay FUSE filesystem that introduces non-determinism into filesystem metadata";
-    mainProgram = "disorderfs";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ pSub ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53fb30c0d1ec..cd589434b254 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1718,10 +1718,6 @@ with pkgs;
     plugins = lib.filter (p: p ? pluginName) (builtins.attrValues discourse.plugins);
   };
 
-  disorderfs = callPackage ../tools/filesystems/disorderfs {
-    asciidoc = asciidoc-full;
-  };
-
   dino = callPackage ../applications/networking/instant-messengers/dino { };
 
   dnschef = python3Packages.callPackage ../tools/networking/dnschef { };
