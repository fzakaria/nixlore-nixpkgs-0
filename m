From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/31] gpio-utils: move to by-name
Date: Thu, 21 Aug 2025 08:33:57 +0000
Message-ID: <435514.patch.e6e9e4844013@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/e6e9e48440136a7417c65f70fc61dbf887d77af1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpio-utils/package.nix       | 30 ++++++++++++++++++++
 pkgs/os-specific/linux/kernel/gpio-utils.nix | 30 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 30 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/gp/gpio-utils/package.nix
 delete mode 100644 pkgs/os-specific/linux/kernel/gpio-utils.nix

diff --git a/pkgs/by-name/gp/gpio-utils/package.nix b/pkgs/by-name/gp/gpio-utils/package.nix
new file mode 100644
index 000000000000..75bdf6434e6a
--- /dev/null
+++ b/pkgs/by-name/gp/gpio-utils/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  linux,
+}:
+
+stdenv.mkDerivation {
+  pname = "gpio-utils";
+  version = linux.version;
+
+  inherit (linux) src makeFlags;
+
+  preConfigure = ''
+    cd tools/gpio
+  '';
+
+  separateDebugInfo = true;
+  installFlags = [
+    "install"
+    "DESTDIR=$(out)"
+    "bindir=/bin"
+  ];
+
+  meta = with lib; {
+    description = "Linux tools to inspect the gpiochip interface";
+    maintainers = with maintainers; [ kwohlfahrt ];
+    platforms = platforms.linux;
+    license = licenses.gpl2Only;
+  };
+}
diff --git a/pkgs/os-specific/linux/kernel/gpio-utils.nix b/pkgs/os-specific/linux/kernel/gpio-utils.nix
deleted file mode 100644
index 75bdf6434e6a..000000000000
--- a/pkgs/os-specific/linux/kernel/gpio-utils.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  linux,
-}:
-
-stdenv.mkDerivation {
-  pname = "gpio-utils";
-  version = linux.version;
-
-  inherit (linux) src makeFlags;
-
-  preConfigure = ''
-    cd tools/gpio
-  '';
-
-  separateDebugInfo = true;
-  installFlags = [
-    "install"
-    "DESTDIR=$(out)"
-    "bindir=/bin"
-  ];
-
-  meta = with lib; {
-    description = "Linux tools to inspect the gpiochip interface";
-    maintainers = with maintainers; [ kwohlfahrt ];
-    platforms = platforms.linux;
-    license = licenses.gpl2Only;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e6ce9df3229..48464b8d7a57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16020,8 +16020,6 @@ with pkgs;
 
   sieveshell = with python3.pkgs; toPythonApplication managesieve;
 
-  gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
-
   inherit (callPackage ../applications/misc/zettlr { }) zettlr;
 
   swift-corelibs-libdispatch = swiftPackages.Dispatch;
