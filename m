From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] libtorrent: rename to libtorrent-rakshasa for clearer distinction from libtorrent-rasterbar
Date: Sat, 30 Aug 2025 22:04:30 +0000
Message-ID: <438731.patch.977c627d78ee@nixpkgs.nixlore.dev>
In-Reply-To: <438731@nixpkgs.nixlore.dev>
References: <438731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438731/commits/977c627d78ee5d15ea161677a1500da1dbdc8587
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libtorrent-rakshasa/package.nix        | 56 +++++++++++++++++++
 pkgs/by-name/li/libtorrent/package.nix        | 56 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 57 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/li/libtorrent-rakshasa/package.nix
 delete mode 100644 pkgs/by-name/li/libtorrent/package.nix

diff --git a/pkgs/by-name/li/libtorrent-rakshasa/package.nix b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
new file mode 100644
index 000000000000..a30747ce9f0e
--- /dev/null
+++ b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
@@ -0,0 +1,56 @@
+# Note: this is rakshasa's version of libtorrent, used mainly by rtorrent.
+# *Do not* mistake it by libtorrent-rasterbar, used by Deluge, qbitttorent etc.
+{
+  curl,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  cppunit,
+  openssl,
+  pkg-config,
+  zlib,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libtorrent-rakshasa";
+  version = "0.16.0";
+
+  src = fetchFromGitHub {
+    owner = "rakshasa";
+    repo = "libtorrent";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-CtLRZK384IlfXoXLIpdXWa8s9M0n0EopKrJGrK6xq3c=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    curl
+    pkg-config
+  ];
+
+  buildInputs = [
+    cppunit
+    openssl
+    zlib
+  ];
+
+  configureFlags = [ "--enable-aligned=yes" ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://github.com/rakshasa/libtorrent";
+    description = "BitTorrent library written in C++ for *nix, with focus on high performance and good code";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      ebzzry
+      codyopel
+      thiagokokada
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/li/libtorrent/package.nix b/pkgs/by-name/li/libtorrent/package.nix
deleted file mode 100644
index e6e3dcb89924..000000000000
--- a/pkgs/by-name/li/libtorrent/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-# Note: this is rakshasa's version of libtorrent, used mainly by rtorrent.
-# *Do not* mistake it by libtorrent-rasterbar, used by Deluge, qbitttorent etc.
-{
-  curl,
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  cppunit,
-  openssl,
-  pkg-config,
-  zlib,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rakshasa-libtorrent";
-  version = "0.16.0";
-
-  src = fetchFromGitHub {
-    owner = "rakshasa";
-    repo = "libtorrent";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-CtLRZK384IlfXoXLIpdXWa8s9M0n0EopKrJGrK6xq3c=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    curl
-    pkg-config
-  ];
-
-  buildInputs = [
-    cppunit
-    openssl
-    zlib
-  ];
-
-  configureFlags = [ "--enable-aligned=yes" ];
-
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://github.com/rakshasa/libtorrent";
-    description = "BitTorrent library written in C++ for *nix, with focus on high performance and good code";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      ebzzry
-      codyopel
-      thiagokokada
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d9387656098c..5d2bd869f819 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1354,6 +1354,7 @@ mapAliases {
   libsoup = lib.warnOnInstantiate "‘libsoup’ has been renamed to ‘libsoup_2_4’" libsoup_2_4; # Added 2024-12-02
   libstdcxx5 = throw "libstdcxx5 is severly outdated and has been removed"; # Added 2024-11-24
   libtensorflow-bin = libtensorflow; # Added 2022-09-25
+  libtorrent = throw "'libtorrent' has been renamed to 'libtorrent-rakshasa' for clearer distinction from 'libtorrent-rasterbar'"; # Added 2025-09-10
   libtorrentRasterbar = throw "'libtorrentRasterbar' has been renamed to/replaced by 'libtorrent-rasterbar'"; # Converted to throw 2024-10-17
   libtorrentRasterbar-1_2_x = throw "'libtorrentRasterbar-1_2_x' has been renamed to/replaced by 'libtorrent-rasterbar-1_2_x'"; # Converted to throw 2024-10-17
   libtorrentRasterbar-2_0_x = throw "'libtorrentRasterbar-2_0_x' has been renamed to/replaced by 'libtorrent-rasterbar-2_0_x'"; # Converted to throw 2024-10-17
