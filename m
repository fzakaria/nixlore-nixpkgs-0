From: "Alwin" <alwin.stockinger@volue.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wb32-dfu-updater: fix broken CMake 4 build
Date: Tue, 07 Oct 2025 19:15:55 +0000
Message-ID: <449615.patch.d32084bf5ccb@nixpkgs.nixlore.dev>
In-Reply-To: <449615@nixpkgs.nixlore.dev>
References: <449615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449615/commits/d32084bf5ccb78f782c48424fad4121fde5fd9af
X-GitHub-Login: Alwin-Stockinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>

Co-authored-by: Grimmauld <soeren@benjos.de>
---
 pkgs/by-name/wb/wb32-dfu-updater/fix-cmake4-build.patch | 7 +++++++
 pkgs/by-name/wb/wb32-dfu-updater/package.nix            | 4 ++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/wb/wb32-dfu-updater/fix-cmake4-build.patch

diff --git a/pkgs/by-name/wb/wb32-dfu-updater/fix-cmake4-build.patch b/pkgs/by-name/wb/wb32-dfu-updater/fix-cmake4-build.patch
new file mode 100644
index 000000000000..288dc154fdd1
--- /dev/null
+++ b/pkgs/by-name/wb/wb32-dfu-updater/fix-cmake4-build.patch
@@ -0,0 +1,7 @@
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,4 +1,4 @@
+-cmake_minimum_required(VERSION 3.0)
++cmake_minimum_required(VERSION 3.10)
+ 
+ set(CMAKE_C_STANDARD 99)
diff --git a/pkgs/by-name/wb/wb32-dfu-updater/package.nix b/pkgs/by-name/wb/wb32-dfu-updater/package.nix
index 91c9f24b9dbb..84730fe04954 100644
--- a/pkgs/by-name/wb/wb32-dfu-updater/package.nix
+++ b/pkgs/by-name/wb/wb32-dfu-updater/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-DKsDVO00JFhR9hIZksFVJLRwC6PF9LCRpf++QywFO2w=";
   };
 
+  patches = [
+    ./fix-cmake4-build.patch # Temporary fix for https://github.com/WestberryTech/wb32-dfu-updater/pull/19
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ libusb1 ];
 
