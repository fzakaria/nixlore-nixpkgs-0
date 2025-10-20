From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/45] fetchDenoDeps: remove shell.nix for development
Date: Mon, 20 Oct 2025 16:53:36 +0000
Message-ID: <453904.patch.043b4c2f25c1@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/043b4c2f25c15eb516d537b1662bc3442be0c70f
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetch-deno-deps/shell.nix  | 13 -------------
 .../fetchDenoDeps-integration-tests/shell.nix      | 14 --------------
 pkgs/test/build-deno-package/shell.nix             |  9 ---------
 3 files changed, 36 deletions(-)
 delete mode 100644 pkgs/build-support/deno/fetch-deno-deps/shell.nix
 delete mode 100644 pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/shell.nix
 delete mode 100644 pkgs/test/build-deno-package/shell.nix

diff --git a/pkgs/build-support/deno/fetch-deno-deps/shell.nix b/pkgs/build-support/deno/fetch-deno-deps/shell.nix
deleted file mode 100644
index 9a8f2063ce57..000000000000
--- a/pkgs/build-support/deno/fetch-deno-deps/shell.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-let
-  inherit (import ../../../../default.nix { }) pkgs;
-
-in
-pkgs.mkShell {
-  buildInputs = with pkgs; [
-    deno
-    rustup
-  ];
-
-  DENO_DIR = "./.deno";
-  shellHook = '''';
-}
diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/shell.nix b/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/shell.nix
deleted file mode 100644
index b651b0a73080..000000000000
--- a/pkgs/test/build-deno-package/fetchDenoDeps-integration-tests/shell.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-let
-  inherit (import ../../../../default.nix { }) pkgs;
-
-in
-pkgs.mkShell {
-  buildInputs = with pkgs; [
-    deno
-    diff-so-fancy
-    static-web-server
-  ];
-
-  DENO_DIR = "./.deno";
-  shellHook = '''';
-}
diff --git a/pkgs/test/build-deno-package/shell.nix b/pkgs/test/build-deno-package/shell.nix
deleted file mode 100644
index 4f34fa2db640..000000000000
--- a/pkgs/test/build-deno-package/shell.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-let
-  pkgs = import ../../../default.nix { };
-in
-pkgs.mkShell {
-  buildInputs = [ pkgs.deno ];
-  DENO_DIR = "./.deno";
-
-  shellHook = '''';
-}
