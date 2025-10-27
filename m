From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] canokey-qemu: move to pkgs/by-name
Date: Mon, 27 Oct 2025 08:37:14 +0000
Message-ID: <456129.patch.ed98e6f1d9fc@nixpkgs.nixlore.dev>
In-Reply-To: <456129@nixpkgs.nixlore.dev>
References: <456129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456129/commits/ed98e6f1d9fc5afaaa3c7d513828ce49bc329eee
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/canokey-qemu/canokey-qemu-memcpy.patch | 41 ++++++++++++
 pkgs/by-name/ca/canokey-qemu/package.nix      | 66 +++++++++++++++++++
 .../by-name/qe/qemu/canokey-qemu-memcpy.patch | 41 ------------
 pkgs/by-name/qe/qemu/canokey-qemu.nix         | 66 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 107 insertions(+), 109 deletions(-)
 create mode 100644 pkgs/by-name/ca/canokey-qemu/canokey-qemu-memcpy.patch
 create mode 100644 pkgs/by-name/ca/canokey-qemu/package.nix
 delete mode 100644 pkgs/by-name/qe/qemu/canokey-qemu-memcpy.patch
 delete mode 100644 pkgs/by-name/qe/qemu/canokey-qemu.nix

diff --git a/pkgs/by-name/ca/canokey-qemu/canokey-qemu-memcpy.patch b/pkgs/by-name/ca/canokey-qemu/canokey-qemu-memcpy.patch
new file mode 100644
index 000000000000..578c687f54cf
--- /dev/null
+++ b/pkgs/by-name/ca/canokey-qemu/canokey-qemu-memcpy.patch
@@ -0,0 +1,41 @@
+From 9e59480d941c40b868ebafa5138bbc71ca87f08e Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Sat, 18 May 2024 09:55:17 +0200
+Subject: [PATCH] Fix build where memcpy is a macro
+
+I got the following compiler error with Clang 16 building for
+x86_64-apple-darwin:
+
+	/tmp/nix-build-canokey-qemu-0-unstable-2023-06-06.drv-0/source/canokey-core/applets/oath/oath.c:44:50: error: too many arguments provided to function-like macro invocation
+	  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
+	                                                 ^
+	/nix/store/vw8y07yai2pjv02s1piw3r5cyhmjbddf-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
+	#define memcpy(dest, src, len)                                  \
+	        ^
+	/tmp/nix-build-canokey-qemu-0-unstable-2023-06-06.drv-0/source/canokey-core/applets/oath/oath.c:44:3: note: parentheses are required around macro argument containing braced initializer list
+	  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
+	  ^
+	                (                                                                            )
+	1 error generated.
+
+Link: https://github.com/canokeys/canokey-core/pull/85
+---
+ canokey-core/applets/oath/oath.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/canokey-core/applets/oath/oath.c b/canokey-core/applets/oath/oath.c
+index bd8361a..2d2c0ef 100644
+--- a/canokey-core/applets/oath/oath.c
++++ b/canokey-core/applets/oath/oath.c
+@@ -41,7 +41,7 @@ int oath_install(uint8_t reset) {
+ static int oath_select(const CAPDU *capdu, RAPDU *rapdu) {
+   if (P2 != 0x00) EXCEPT(SW_WRONG_P1P2);
+ 
+-  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
++  memcpy(RDATA, ((uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}), 7);
+   if (read_attr(OATH_FILE, ATTR_HANDLE, RDATA + 7, HANDLE_LEN) < 0) return -1;
+   LL = 7 + HANDLE_LEN;
+ 
+-- 
+2.44.0
+
diff --git a/pkgs/by-name/ca/canokey-qemu/package.nix b/pkgs/by-name/ca/canokey-qemu/package.nix
new file mode 100644
index 000000000000..be8235b8dda4
--- /dev/null
+++ b/pkgs/by-name/ca/canokey-qemu/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation rec {
+  pname = "canokey-qemu";
+  version = "0-unstable-2023-06-06";
+  rev = "151568c34f5e92b086b7a3a62a11c43dd39f628b";
+
+  src = fetchFromGitHub {
+    owner = "canokeys";
+    repo = "canokey-qemu";
+    inherit rev;
+    fetchSubmodules = true;
+    hash = "sha256-4V/2UOgGWgL+tFJO/k90bCDjWSVyIpxw3nYi9NU/OxA=";
+  };
+
+  patches = [
+    ./canokey-qemu-memcpy.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace canokey-core/CMakeLists.txt \
+      --replace "COMMAND git describe --always --tags --long --abbrev=8 --dirty >>" "COMMAND echo '$rev' >>"
+  '';
+
+  preConfigure = ''
+    cmakeFlagsArray+=(
+      -DCMAKE_C_FLAGS=${
+        lib.escapeShellArg (
+          [
+            "-Wno-error=unused-but-set-parameter"
+            "-Wno-error=unused-but-set-variable"
+          ]
+          ++ lib.optionals stdenv.cc.isClang [
+            "-Wno-error=documentation"
+          ]
+        )
+      }
+    )
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/canokeys/canokey-qemu";
+    description = "CanoKey QEMU Virt Card";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ oxalica ];
+    # Uses a four‐year‐old patched vendored version of Mbed TLS for
+    # cryptography that doesn’t build with CMake 4. Doesn’t build with
+    # gurrent versions of `canokey-core`, either. No upstream
+    # development since 2023.
+    broken = true;
+  };
+}
diff --git a/pkgs/by-name/qe/qemu/canokey-qemu-memcpy.patch b/pkgs/by-name/qe/qemu/canokey-qemu-memcpy.patch
deleted file mode 100644
index 578c687f54cf..000000000000
--- a/pkgs/by-name/qe/qemu/canokey-qemu-memcpy.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 9e59480d941c40b868ebafa5138bbc71ca87f08e Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Sat, 18 May 2024 09:55:17 +0200
-Subject: [PATCH] Fix build where memcpy is a macro
-
-I got the following compiler error with Clang 16 building for
-x86_64-apple-darwin:
-
-	/tmp/nix-build-canokey-qemu-0-unstable-2023-06-06.drv-0/source/canokey-core/applets/oath/oath.c:44:50: error: too many arguments provided to function-like macro invocation
-	  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
-	                                                 ^
-	/nix/store/vw8y07yai2pjv02s1piw3r5cyhmjbddf-Libsystem-1238.60.2/include/secure/_string.h:64:9: note: macro 'memcpy' defined here
-	#define memcpy(dest, src, len)                                  \
-	        ^
-	/tmp/nix-build-canokey-qemu-0-unstable-2023-06-06.drv-0/source/canokey-core/applets/oath/oath.c:44:3: note: parentheses are required around macro argument containing braced initializer list
-	  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
-	  ^
-	                (                                                                            )
-	1 error generated.
-
-Link: https://github.com/canokeys/canokey-core/pull/85
----
- canokey-core/applets/oath/oath.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/canokey-core/applets/oath/oath.c b/canokey-core/applets/oath/oath.c
-index bd8361a..2d2c0ef 100644
---- a/canokey-core/applets/oath/oath.c
-+++ b/canokey-core/applets/oath/oath.c
-@@ -41,7 +41,7 @@ int oath_install(uint8_t reset) {
- static int oath_select(const CAPDU *capdu, RAPDU *rapdu) {
-   if (P2 != 0x00) EXCEPT(SW_WRONG_P1P2);
- 
--  memcpy(RDATA, (uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}, 7);
-+  memcpy(RDATA, ((uint8_t[]){OATH_TAG_VERSION, 3, 0x05, 0x05, 0x05, OATH_TAG_NAME, HANDLE_LEN}), 7);
-   if (read_attr(OATH_FILE, ATTR_HANDLE, RDATA + 7, HANDLE_LEN) < 0) return -1;
-   LL = 7 + HANDLE_LEN;
- 
--- 
-2.44.0
-
diff --git a/pkgs/by-name/qe/qemu/canokey-qemu.nix b/pkgs/by-name/qe/qemu/canokey-qemu.nix
deleted file mode 100644
index be8235b8dda4..000000000000
--- a/pkgs/by-name/qe/qemu/canokey-qemu.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  unstableGitUpdater,
-}:
-stdenv.mkDerivation rec {
-  pname = "canokey-qemu";
-  version = "0-unstable-2023-06-06";
-  rev = "151568c34f5e92b086b7a3a62a11c43dd39f628b";
-
-  src = fetchFromGitHub {
-    owner = "canokeys";
-    repo = "canokey-qemu";
-    inherit rev;
-    fetchSubmodules = true;
-    hash = "sha256-4V/2UOgGWgL+tFJO/k90bCDjWSVyIpxw3nYi9NU/OxA=";
-  };
-
-  patches = [
-    ./canokey-qemu-memcpy.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace canokey-core/CMakeLists.txt \
-      --replace "COMMAND git describe --always --tags --long --abbrev=8 --dirty >>" "COMMAND echo '$rev' >>"
-  '';
-
-  preConfigure = ''
-    cmakeFlagsArray+=(
-      -DCMAKE_C_FLAGS=${
-        lib.escapeShellArg (
-          [
-            "-Wno-error=unused-but-set-parameter"
-            "-Wno-error=unused-but-set-variable"
-          ]
-          ++ lib.optionals stdenv.cc.isClang [
-            "-Wno-error=documentation"
-          ]
-        )
-      }
-    )
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    homepage = "https://github.com/canokeys/canokey-qemu";
-    description = "CanoKey QEMU Virt Card";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ oxalica ];
-    # Uses a four‐year‐old patched vendored version of Mbed TLS for
-    # cryptography that doesn’t build with CMake 4. Doesn’t build with
-    # gurrent versions of `canokey-core`, either. No upstream
-    # development since 2023.
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6c58ad80689..d97565e657b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10333,8 +10333,6 @@ with pkgs;
     userOnly = true;
   };
 
-  canokey-qemu = callPackage ../applications/virtualization/qemu/canokey-qemu.nix { };
-
   wrapQemuBinfmtP = callPackage ../by-name/qe/qemu/binfmt-p-wrapper.nix { };
 
   qmediathekview = libsForQt5.callPackage ../applications/video/qmediathekview { };
