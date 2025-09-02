From: "lzutao" <taolzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] previous: init at 3.9
Date: Tue, 02 Sep 2025 14:32:05 +0000
Message-ID: <439581.patch.b0abc42b7fbb@nixpkgs.nixlore.dev>
In-Reply-To: <439581@nixpkgs.nixlore.dev>
References: <439581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439581/commits/b0abc42b7fbb327f2e9f13bf7b0b6b4171d62d29
X-GitHub-Login: tesuji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
---
 pkgs/by-name/pr/previous/package.nix | 71 ++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/pr/previous/package.nix

diff --git a/pkgs/by-name/pr/previous/package.nix b/pkgs/by-name/pr/previous/package.nix
new file mode 100644
index 000000000000..68521f665b5d
--- /dev/null
+++ b/pkgs/by-name/pr/previous/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchsvn,
+  cmake,
+  SDL2,
+  libpcap,
+  libpng,
+  zlib,
+  readline,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+let
+  revision = "1667";
+in
+stdenv.mkDerivation {
+  pname = "previous";
+  version = "3.9-unstable-2025-07-21";
+
+  src = fetchsvn {
+    url = "svn://svn.code.sf.net/p/previous/code/trunk";
+    rev = revision;
+    hash = "sha256-/uAcYwWgGPFVlH6Klp5BXxnVdoBI30FZjmDqQRUEofM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    SDL2 # for sdl-config during build time
+    copyDesktopItems
+  ];
+  buildInputs = [
+    libpcap
+    libpng
+    zlib
+    readline
+  ];
+
+  cmakeFlags = [
+    "-Wno-dev" # suppress noisy cmake warnings
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "previous";
+      exec = "previous";
+      icon = "Previous-icon.bmp";
+      comment = "NeXT 68k workstation emulator";
+      desktopName = "previous";
+      categories = [
+        "Emulator"
+        "System"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    cp src/ditool/ditool $out/bin/
+  '';
+
+  meta = {
+    description = "NeXT computer hardware emulator";
+    homepage = "https://previous.unixdude.net/";
+    downloadPage = "https://sourceforge.net/projects/previous/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ tesuji ];
+    platforms = lib.platforms.linux;
+    mainProgram = "previous";
+  };
+}
