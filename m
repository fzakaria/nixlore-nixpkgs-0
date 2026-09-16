From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apple-sdk: add tests for different versions
Date: Wed, 16 Sep 2026 22:23:09 +0000
Message-ID: <564039.patch.927856c7c3b9@nixpkgs.nixlore.dev>
In-Reply-To: <564039@nixpkgs.nixlore.dev>
References: <564039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564039/commits/927856c7c3b95fe8d111e3676ce8a8e7037220d9
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apple-sdk/package.nix         |  1 +
 .../ap/apple-sdk/tests/15/apple-sdk_15-test.m | 10 +++
 .../by-name/ap/apple-sdk/tests/15/meson.build |  2 +
 .../ap/apple-sdk/tests/26/apple-sdk_26-test.m | 21 +++++++
 .../by-name/ap/apple-sdk/tests/26/meson.build |  2 +
 .../ap/apple-sdk/tests/27/apple-sdk_27-test.m | 15 +++++
 .../by-name/ap/apple-sdk/tests/27/meson.build |  2 +
 pkgs/by-name/ap/apple-sdk/tests/default.nix   | 61 +++++++++++++++++++
 8 files changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/ap/apple-sdk/tests/15/apple-sdk_15-test.m
 create mode 100644 pkgs/by-name/ap/apple-sdk/tests/15/meson.build
 create mode 100644 pkgs/by-name/ap/apple-sdk/tests/26/apple-sdk_26-test.m
 create mode 100644 pkgs/by-name/ap/apple-sdk/tests/26/meson.build
 create mode 100644 pkgs/by-name/ap/apple-sdk/tests/27/apple-sdk_27-test.m
 create mode 100644 pkgs/by-name/ap/apple-sdk/tests/27/meson.build
 create mode 100644 pkgs/by-name/ap/apple-sdk/tests/default.nix

diff --git a/pkgs/by-name/ap/apple-sdk/package.nix b/pkgs/by-name/ap/apple-sdk/package.nix
index 761ebb903e8f..04a0fdee1e0a 100644
--- a/pkgs/by-name/ap/apple-sdk/package.nix
+++ b/pkgs/by-name/ap/apple-sdk/package.nix
@@ -100,6 +100,7 @@ stdenvNoCC.mkDerivation (
 
     passthru = {
       sdkroot = finalAttrs.finalPackage + "/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk";
+      tests = callPackage ./tests { };
     };
 
     __structuredAttrs = true;
diff --git a/pkgs/by-name/ap/apple-sdk/tests/15/apple-sdk_15-test.m b/pkgs/by-name/ap/apple-sdk/tests/15/apple-sdk_15-test.m
new file mode 100644
index 000000000000..f2e55a76e92f
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk/tests/15/apple-sdk_15-test.m
@@ -0,0 +1,10 @@
+#include <math.h>
+#include <stdio.h>
+
+int main() {
+    if (@available(macOS 15, *)) {
+        printf("%f\n", (double) __sqrtf16(2));
+    } else {
+        printf(":(\n");
+    }
+}
diff --git a/pkgs/by-name/ap/apple-sdk/tests/15/meson.build b/pkgs/by-name/ap/apple-sdk/tests/15/meson.build
new file mode 100644
index 000000000000..c2d56fd595d2
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk/tests/15/meson.build
@@ -0,0 +1,2 @@
+project('apple-sdk_15-test', 'objc')
+executable('apple-sdk_15-test', 'apple-sdk_15-test.m', install : true)
diff --git a/pkgs/by-name/ap/apple-sdk/tests/26/apple-sdk_26-test.m b/pkgs/by-name/ap/apple-sdk/tests/26/apple-sdk_26-test.m
new file mode 100644
index 000000000000..21fc3af5253a
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk/tests/26/apple-sdk_26-test.m
@@ -0,0 +1,21 @@
+#include <stdio.h>
+#include <spawn.h>
+
+int main(int argc, char** argv, char** env) {
+    if (@available(macOS 26, *)) {
+        int ret;
+        pid_t pid;
+        posix_spawn_file_actions_t actions;
+        if ((ret = posix_spawn_file_actions_init(&actions))) {
+            printf("cannot create file_actions\n");
+        }
+        if ((ret = posix_spawn_file_actions_addchdir(&actions, "/tmp"))) {
+            printf("cannot add_chdir\n");
+        }
+        if ((ret = posix_spawnp(&pid, "pwd", &actions, NULL, argv, env))) {
+            printf("cannot spawn\n");
+        }
+    } else {
+        printf(":(\n");
+    }
+}
diff --git a/pkgs/by-name/ap/apple-sdk/tests/26/meson.build b/pkgs/by-name/ap/apple-sdk/tests/26/meson.build
new file mode 100644
index 000000000000..ef3a4c6179aa
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk/tests/26/meson.build
@@ -0,0 +1,2 @@
+project('apple-sdk_26-test', 'objc')
+executable('apple-sdk_26-test', 'apple-sdk_26-test.m', install : true)
diff --git a/pkgs/by-name/ap/apple-sdk/tests/27/apple-sdk_27-test.m b/pkgs/by-name/ap/apple-sdk/tests/27/apple-sdk_27-test.m
new file mode 100644
index 000000000000..6ae05bc7bc69
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk/tests/27/apple-sdk_27-test.m
@@ -0,0 +1,15 @@
+#include <sys/unistd.h>
+#include <stdio.h>
+
+int main() {
+    if (@available(macOS 27, *)) {
+        int ret = dup3(1, 3, 0);
+        if (ret < 0) {
+            printf("dup3(1,3,0) failed with error\n");
+            return -1;
+        }
+        dprintf(3, ":)\n");
+    } else {
+        printf(":(\n");
+    }
+}
diff --git a/pkgs/by-name/ap/apple-sdk/tests/27/meson.build b/pkgs/by-name/ap/apple-sdk/tests/27/meson.build
new file mode 100644
index 000000000000..9169cd8d251b
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk/tests/27/meson.build
@@ -0,0 +1,2 @@
+project('apple-sdk_27-test', 'objc')
+executable('apple-sdk_27-test', 'apple-sdk_27-test.m', install : true)
diff --git a/pkgs/by-name/ap/apple-sdk/tests/default.nix b/pkgs/by-name/ap/apple-sdk/tests/default.nix
new file mode 100644
index 000000000000..5cb2f5cf7c99
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk/tests/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  ninja,
+  meson,
+  apple-sdk_15,
+  apple-sdk_26,
+  apple-sdk_27,
+}:
+{
+  apple-sdk_15 = stdenv.mkDerivation {
+    name = "apple-sdk_15-test";
+
+    src = ./15;
+
+    nativeBuildInputs = [
+      meson
+      ninja
+    ];
+
+    buildInputs = [
+      apple-sdk_15
+    ];
+
+    meta.mainProgram = "apple-sdk_15-test";
+  };
+
+  apple-sdk_26 = stdenv.mkDerivation {
+    name = "apple-sdk_26-test";
+
+    src = ./26;
+
+    nativeBuildInputs = [
+      meson
+      ninja
+    ];
+
+    buildInputs = [
+      apple-sdk_26
+    ];
+
+    meta.mainProgram = "apple-sdk_26-test";
+  };
+
+  apple-sdk_27 = stdenv.mkDerivation {
+    name = "apple-sdk_27-test";
+
+    src = ./27;
+
+    nativeBuildInputs = [
+      meson
+      ninja
+    ];
+
+    buildInputs = [
+      apple-sdk_27
+    ];
+
+    meta.mainProgram = "apple-sdk_27-test";
+  };
+}
