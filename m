From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] apple-sdk_26-test: init
Date: Thu, 23 Oct 2025 02:12:30 +0000
Message-ID: <454747.patch.088c4adc0a13@nixpkgs.nixlore.dev>
In-Reply-To: <454747@nixpkgs.nixlore.dev>
References: <454747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454747/commits/088c4adc0a13161783e524c6891eb68da02d3b3d
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should compile with the Xcode 26 toolchain, and should run on all
versions of macOS. On 26+, it should print "/private/tmp", while on
earlier versions it should print ":(".

It should fail to build in nixpkgs
---
 pkgs/by-name/ap/apple-sdk_26-test/package.nix | 19 +++++++++++++++++
 .../apple-sdk_26-test/src/apple-sdk_26-test.m | 21 +++++++++++++++++++
 .../ap/apple-sdk_26-test/src/meson.build      |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ap/apple-sdk_26-test/package.nix
 create mode 100644 pkgs/by-name/ap/apple-sdk_26-test/src/apple-sdk_26-test.m
 create mode 100644 pkgs/by-name/ap/apple-sdk_26-test/src/meson.build

diff --git a/pkgs/by-name/ap/apple-sdk_26-test/package.nix b/pkgs/by-name/ap/apple-sdk_26-test/package.nix
new file mode 100644
index 000000000000..dfb5aa59c7b8
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk_26-test/package.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  stdenv,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation {
+  name = "apple-sdk_26-test";
+
+  src = ./src;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  meta.mainProgram = "apple-sdk_26-test";
+}
diff --git a/pkgs/by-name/ap/apple-sdk_26-test/src/apple-sdk_26-test.m b/pkgs/by-name/ap/apple-sdk_26-test/src/apple-sdk_26-test.m
new file mode 100644
index 000000000000..21fc3af5253a
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk_26-test/src/apple-sdk_26-test.m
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
diff --git a/pkgs/by-name/ap/apple-sdk_26-test/src/meson.build b/pkgs/by-name/ap/apple-sdk_26-test/src/meson.build
new file mode 100644
index 000000000000..ef3a4c6179aa
--- /dev/null
+++ b/pkgs/by-name/ap/apple-sdk_26-test/src/meson.build
@@ -0,0 +1,2 @@
+project('apple-sdk_26-test', 'objc')
+executable('apple-sdk_26-test', 'apple-sdk_26-test.m', install : true)
