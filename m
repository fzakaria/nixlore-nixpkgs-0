From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] apple-sdk_26-test: drop
Date: Thu, 23 Oct 2025 02:12:34 +0000
Message-ID: <454747.patch.e7e541877fcc@nixpkgs.nixlore.dev>
In-Reply-To: <454747@nixpkgs.nixlore.dev>
References: <454747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454747/commits/e7e541877fcce8e2cfedeec174d99525e657c81f
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apple-sdk_26-test/package.nix | 26 -------------------
 .../apple-sdk_26-test/src/apple-sdk_26-test.m | 21 ---------------
 .../ap/apple-sdk_26-test/src/meson.build      |  2 --
 3 files changed, 49 deletions(-)
 delete mode 100644 pkgs/by-name/ap/apple-sdk_26-test/package.nix
 delete mode 100644 pkgs/by-name/ap/apple-sdk_26-test/src/apple-sdk_26-test.m
 delete mode 100644 pkgs/by-name/ap/apple-sdk_26-test/src/meson.build

diff --git a/pkgs/by-name/ap/apple-sdk_26-test/package.nix b/pkgs/by-name/ap/apple-sdk_26-test/package.nix
deleted file mode 100644
index e177316c8dcd..000000000000
--- a/pkgs/by-name/ap/apple-sdk_26-test/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  stdenv,
-  meson,
-  ninja,
-  apple-sdk_26,
-  darwinMinVersionHook
-}:
-
-stdenv.mkDerivation {
-  name = "apple-sdk_26-test";
-
-  src = ./src;
-
-  nativeBuildInputs = [
-    meson
-    ninja
-  ];
-
-  buildInputs = [
-    apple-sdk_26
-    (darwinMinVersionHook "26.0")
-  ];
-
-  meta.mainProgram = "apple-sdk_26-test";
-}
diff --git a/pkgs/by-name/ap/apple-sdk_26-test/src/apple-sdk_26-test.m b/pkgs/by-name/ap/apple-sdk_26-test/src/apple-sdk_26-test.m
deleted file mode 100644
index 21fc3af5253a..000000000000
--- a/pkgs/by-name/ap/apple-sdk_26-test/src/apple-sdk_26-test.m
+++ /dev/null
@@ -1,21 +0,0 @@
-#include <stdio.h>
-#include <spawn.h>
-
-int main(int argc, char** argv, char** env) {
-    if (@available(macOS 26, *)) {
-        int ret;
-        pid_t pid;
-        posix_spawn_file_actions_t actions;
-        if ((ret = posix_spawn_file_actions_init(&actions))) {
-            printf("cannot create file_actions\n");
-        }
-        if ((ret = posix_spawn_file_actions_addchdir(&actions, "/tmp"))) {
-            printf("cannot add_chdir\n");
-        }
-        if ((ret = posix_spawnp(&pid, "pwd", &actions, NULL, argv, env))) {
-            printf("cannot spawn\n");
-        }
-    } else {
-        printf(":(\n");
-    }
-}
diff --git a/pkgs/by-name/ap/apple-sdk_26-test/src/meson.build b/pkgs/by-name/ap/apple-sdk_26-test/src/meson.build
deleted file mode 100644
index ef3a4c6179aa..000000000000
--- a/pkgs/by-name/ap/apple-sdk_26-test/src/meson.build
+++ /dev/null
@@ -1,2 +0,0 @@
-project('apple-sdk_26-test', 'objc')
-executable('apple-sdk_26-test', 'apple-sdk_26-test.m', install : true)
