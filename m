From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdformat: rename to sdformatlinux
Date: Fri, 17 Apr 2026 11:43:44 +0000
Message-ID: <510862.patch.ca79b45947b5@nixpkgs.nixlore.dev>
In-Reply-To: <510862@nixpkgs.nixlore.dev>
References: <510862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510862/commits/ca79b45947b5a20baeed529f515f9c91c285c4cc
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the profi200/sdFormatLinux CLI tool (currently packaged as
`sdformat`) to `sdformatlinux` to free the `sdformat` attribute for the
more widely-known gazebosim/sdformat library (SDF parser used by Gazebo
and ROS).

Co-Authored-By: Claude Opus 4.7 <noreply@anthropic.com>
---
 pkgs/by-name/sd/sdformat/package.nix          | 49 -------------------
 .../sdformat/remove-hardcoded-lsblk-path.diff | 39 ---------------
 pkgs/by-name/sd/sdformatlinux/package.nix     | 49 +++++++++++++++++++
 .../remove-hardcoded-lsblk-path.diff          | 39 +++++++++++++++
 4 files changed, 88 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/sd/sdformat/package.nix
 delete mode 100644 pkgs/by-name/sd/sdformat/remove-hardcoded-lsblk-path.diff
 create mode 100644 pkgs/by-name/sd/sdformatlinux/package.nix
 create mode 100644 pkgs/by-name/sd/sdformatlinux/remove-hardcoded-lsblk-path.diff

diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
deleted file mode 100644
index 1c84dcf5950a..000000000000
--- a/pkgs/by-name/sd/sdformat/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  util-linuxMinimal,
-  installShellFiles,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sdformat";
-  version = "0.2.0";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "profi200";
-    repo = "sdFormatLinux";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-AoAhP1dr+hQSnOpZC0oHt0j3fUVNVhD+3jWm6iMfskk=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  patches = [ ./remove-hardcoded-lsblk-path.diff ];
-
-  strictDeps = true;
-
-  makeFlags = [
-    "TARGET=${finalAttrs.pname}"
-    "LSBLK_PATH=${lib.getExe' util-linuxMinimal "lsblk"}"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    installBin ${finalAttrs.pname}
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Format your SD card the way the SD Association intended";
-    homepage = "https://github.com/profi200/sdFormatLinux";
-    license = lib.licenses.mit;
-    mainProgram = finalAttrs.pname;
-    maintainers = with lib.maintainers; [ thiagokokada ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/sd/sdformat/remove-hardcoded-lsblk-path.diff b/pkgs/by-name/sd/sdformat/remove-hardcoded-lsblk-path.diff
deleted file mode 100644
index 22d786ae9fb7..000000000000
--- a/pkgs/by-name/sd/sdformat/remove-hardcoded-lsblk-path.diff
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git i/Makefile w/Makefile
-index c45b32b..258189c 100644
---- i/Makefile
-+++ w/Makefile
-@@ -5,7 +5,8 @@ TARGET   := $(notdir $(CURDIR))
- BUILD    := build
- INCLUDES := include
- SOURCES  := source
--DEFINES  := -D_FORTIFY_SOURCE=2
-+LSBLK_PATH ?= /usr/bin/lsblk
-+DEFINES  := -D_FORTIFY_SOURCE=2 -DLSBLK_PATH=\"$(LSBLK_PATH)\"
- 
- 
- # Compiler settings
-diff --git i/source/blockdev.cpp w/source/blockdev.cpp
-index a179604..b4de5ef 100644
---- i/source/blockdev.cpp
-+++ w/source/blockdev.cpp
-@@ -7,6 +7,7 @@
- #include <errno.h>
- #include <fcntl.h>     // open()...
- #include <linux/fs.h>  // BLKGETSIZE64...
-+#include <limits.h>    // PATH_MAX
- #include <sys/ioctl.h> // ioctl()...
- #include <sys/stat.h>  // S_IRUSR, S_IWUSR...
- #include <unistd.h>    // write(), close()...
-@@ -21,8 +22,10 @@
- static int checkDevice(const char *const path)
- {
- 	int res = EINVAL; // By default assume the given path is not a suitable device.
--	char cmd[64] = "/usr/bin/lsblk -dnr -oTYPE,HOTPLUG,PHY-SEC ";
--	strncpy(&cmd[43], path, sizeof(cmd) - 43);
-+	const char cmdPrefix[] = LSBLK_PATH " -dnr -oTYPE,HOTPLUG,PHY-SEC ";
-+	char cmd[sizeof(cmdPrefix) + PATH_MAX];
-+	memcpy(cmd, cmdPrefix, sizeof(cmdPrefix) - 1);
-+	strncpy(&cmd[sizeof(cmdPrefix) - 1], path, sizeof(cmd) - sizeof(cmdPrefix));
- 	cmd[sizeof(cmd) - 1] = '\0';
- 	FILE *const p = ::popen(cmd, "r");
- 	if(p == nullptr)
diff --git a/pkgs/by-name/sd/sdformatlinux/package.nix b/pkgs/by-name/sd/sdformatlinux/package.nix
new file mode 100644
index 000000000000..86353965dd49
--- /dev/null
+++ b/pkgs/by-name/sd/sdformatlinux/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  util-linuxMinimal,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sdformatlinux";
+  version = "0.2.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "profi200";
+    repo = "sdFormatLinux";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-AoAhP1dr+hQSnOpZC0oHt0j3fUVNVhD+3jWm6iMfskk=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  patches = [ ./remove-hardcoded-lsblk-path.diff ];
+
+  strictDeps = true;
+
+  makeFlags = [
+    "TARGET=${finalAttrs.pname}"
+    "LSBLK_PATH=${lib.getExe' util-linuxMinimal "lsblk"}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin ${finalAttrs.pname}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Format your SD card the way the SD Association intended";
+    homepage = "https://github.com/profi200/sdFormatLinux";
+    license = lib.licenses.mit;
+    mainProgram = finalAttrs.pname;
+    maintainers = with lib.maintainers; [ thiagokokada ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/sd/sdformatlinux/remove-hardcoded-lsblk-path.diff b/pkgs/by-name/sd/sdformatlinux/remove-hardcoded-lsblk-path.diff
new file mode 100644
index 000000000000..22d786ae9fb7
--- /dev/null
+++ b/pkgs/by-name/sd/sdformatlinux/remove-hardcoded-lsblk-path.diff
@@ -0,0 +1,39 @@
+diff --git i/Makefile w/Makefile
+index c45b32b..258189c 100644
+--- i/Makefile
++++ w/Makefile
+@@ -5,7 +5,8 @@ TARGET   := $(notdir $(CURDIR))
+ BUILD    := build
+ INCLUDES := include
+ SOURCES  := source
+-DEFINES  := -D_FORTIFY_SOURCE=2
++LSBLK_PATH ?= /usr/bin/lsblk
++DEFINES  := -D_FORTIFY_SOURCE=2 -DLSBLK_PATH=\"$(LSBLK_PATH)\"
+ 
+ 
+ # Compiler settings
+diff --git i/source/blockdev.cpp w/source/blockdev.cpp
+index a179604..b4de5ef 100644
+--- i/source/blockdev.cpp
++++ w/source/blockdev.cpp
+@@ -7,6 +7,7 @@
+ #include <errno.h>
+ #include <fcntl.h>     // open()...
+ #include <linux/fs.h>  // BLKGETSIZE64...
++#include <limits.h>    // PATH_MAX
+ #include <sys/ioctl.h> // ioctl()...
+ #include <sys/stat.h>  // S_IRUSR, S_IWUSR...
+ #include <unistd.h>    // write(), close()...
+@@ -21,8 +22,10 @@
+ static int checkDevice(const char *const path)
+ {
+ 	int res = EINVAL; // By default assume the given path is not a suitable device.
+-	char cmd[64] = "/usr/bin/lsblk -dnr -oTYPE,HOTPLUG,PHY-SEC ";
+-	strncpy(&cmd[43], path, sizeof(cmd) - 43);
++	const char cmdPrefix[] = LSBLK_PATH " -dnr -oTYPE,HOTPLUG,PHY-SEC ";
++	char cmd[sizeof(cmdPrefix) + PATH_MAX];
++	memcpy(cmd, cmdPrefix, sizeof(cmdPrefix) - 1);
++	strncpy(&cmd[sizeof(cmdPrefix) - 1], path, sizeof(cmd) - sizeof(cmdPrefix));
+ 	cmd[sizeof(cmd) - 1] = '\0';
+ 	FILE *const p = ::popen(cmd, "r");
+ 	if(p == nullptr)
