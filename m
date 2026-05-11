From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] lysncd: migrate to by-name
Date: Mon, 11 May 2026 17:15:33 +0000
Message-ID: <519079.patch.f7b5010a15d0@nixpkgs.nixlore.dev>
In-Reply-To: <519079@nixpkgs.nixlore.dev>
References: <519079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519079/commits/f7b5010a15d0717d0fe64e0e382084fc90168f3a
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../networking/sync/lsyncd/default.nix        | 68 ------------------
 pkgs/by-name/ls/lsyncd/package.nix            | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 71 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/applications/networking/sync/lsyncd/default.nix
 create mode 100644 pkgs/by-name/ls/lsyncd/package.nix

diff --git a/pkgs/applications/networking/sync/lsyncd/default.nix b/pkgs/applications/networking/sync/lsyncd/default.nix
deleted file mode 100644
index a18048f3fdcd..000000000000
--- a/pkgs/applications/networking/sync/lsyncd/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  lua,
-  pkg-config,
-  rsync,
-  asciidoc,
-  libxml2,
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  libxslt,
-  darwin,
-}:
-
-let
-  xnu = darwin.sourceRelease "xnu";
-in
-stdenv.mkDerivation rec {
-  pname = "lsyncd";
-  version = "2.3.1";
-
-  src = fetchFromGitHub {
-    owner = "axkibe";
-    repo = "lsyncd";
-    rev = "release-${version}";
-    hash = "sha256-QBmvS1HGF3VWS+5aLgDr9AmUfEsuSz+DTFIeql2XHH4=";
-  };
-
-  postPatch = ''
-    substituteInPlace default-rsync.lua \
-      --replace "/usr/bin/rsync" "${rsync}/bin/rsync"
-  '';
-
-  # Special flags needed on Darwin:
-  # https://github.com/axkibe/lsyncd/blob/42413cabbedca429d55a5378f6e830f191f3cc86/INSTALL#L51
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DWITH_INOTIFY=OFF"
-    "-DWITH_FSEVENTS=ON"
-    "-DXNU_DIR=${xnu}"
-  ];
-
-  dontUseCmakeBuildDir = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    rsync
-    lua
-    asciidoc
-    libxml2
-    docbook_xml_dtd_45
-    docbook_xsl
-    libxslt
-  ];
-
-  meta = {
-    homepage = "https://github.com/axkibe/lsyncd";
-    description = "Utility that synchronizes local directories with remote targets";
-    mainProgram = "lsyncd";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ bobvanderlinden ];
-  };
-}
diff --git a/pkgs/by-name/ls/lsyncd/package.nix b/pkgs/by-name/ls/lsyncd/package.nix
new file mode 100644
index 000000000000..90c0306b15f9
--- /dev/null
+++ b/pkgs/by-name/ls/lsyncd/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  cmake,
+  pkg-config,
+
+  rsync,
+  lua5_2_compat,
+  asciidoc,
+  libxml2,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  libxslt,
+  darwin,
+}:
+
+let
+  xnu = darwin.sourceRelease "xnu";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lsyncd";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "lsyncd";
+    repo = "lsyncd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QBmvS1HGF3VWS+5aLgDr9AmUfEsuSz+DTFIeql2XHH4=";
+  };
+
+  postPatch = ''
+    substituteInPlace default-rsync.lua \
+      --replace "/usr/bin/rsync" "${rsync}/bin/rsync"
+  '';
+
+  # Special flags needed on Darwin:
+  # https://github.com/lsyncd/lsyncd/blob/42413cabbedca429d55a5378f6e830f191f3cc86/INSTALL#L51
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DWITH_INOTIFY=OFF"
+    "-DWITH_FSEVENTS=ON"
+    "-DXNU_DIR=${xnu}"
+  ];
+
+  dontUseCmakeBuildDir = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    rsync
+    lua5_2_compat
+    asciidoc
+    libxml2
+    docbook_xml_dtd_45
+    docbook_xsl
+    libxslt
+  ];
+
+  meta = {
+    homepage = "https://github.com/lsyncd/lsyncd";
+    description = "Utility that synchronizes local directories with remote targets";
+    mainProgram = "lsyncd";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ bobvanderlinden ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52e35d5ba0fa..6efbc06c786f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2583,10 +2583,6 @@ with pkgs;
 
   logstash-contrib = callPackage ../tools/misc/logstash/contrib.nix { };
 
-  lsyncd = callPackage ../applications/networking/sync/lsyncd {
-    lua = lua5_2_compat;
-  };
-
   lagrange-tui = lagrange.override { enableTUI = true; };
 
   kzipmix = pkgsi686Linux.callPackage ../tools/compression/kzipmix { };
