From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] radicle-node{,-unstable}: use nix-update-script
Date: Fri, 18 Sep 2026 18:43:12 +0000
Message-ID: <564685.patch.9799732227e4@nixpkgs.nixlore.dev>
In-Reply-To: <564685@nixpkgs.nixlore.dev>
References: <564685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564685/commits/9799732227e4183b4fd633b1cbfabc9a64917422
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-node-unstable/package.nix        | 5 ++++-
 pkgs/by-name/ra/radicle-node-unstable/update-unstable.sh | 6 ------
 pkgs/by-name/ra/radicle-node/package.nix                 | 4 +++-
 pkgs/by-name/ra/radicle-node/update.sh                   | 5 -----
 4 files changed, 7 insertions(+), 13 deletions(-)
 delete mode 100755 pkgs/by-name/ra/radicle-node-unstable/update-unstable.sh
 delete mode 100755 pkgs/by-name/ra/radicle-node/update.sh

diff --git a/pkgs/by-name/ra/radicle-node-unstable/package.nix b/pkgs/by-name/ra/radicle-node-unstable/package.nix
index 63d28071abb8..7af2d152a32c 100644
--- a/pkgs/by-name/ra/radicle-node-unstable/package.nix
+++ b/pkgs/by-name/ra/radicle-node-unstable/package.nix
@@ -4,5 +4,8 @@ radicle-node.override {
   version = "1.10.3";
   srcHash = "sha256-xbVu+s4TQMc6fA8iUNq01y5lDxfC76Pwe6Z2rqA6C5Q=";
   cargoHash = "sha256-zQ6XnDJt3pek0WzC0J8PY111LGuzZeSCZ1QxwYAhPWw=";
-  updateScript = ./update-unstable.sh;
+  updateScriptExtraArgs = [
+    "--version=unstable"
+    "--override-filename=pkgs/by-name/ra/radicle-node-unstable/package.nix"
+  ];
 }
diff --git a/pkgs/by-name/ra/radicle-node-unstable/update-unstable.sh b/pkgs/by-name/ra/radicle-node-unstable/update-unstable.sh
deleted file mode 100755
index 5f5522f11ebb..000000000000
--- a/pkgs/by-name/ra/radicle-node-unstable/update-unstable.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnugrep gnused common-updater-scripts nix-update
-
-version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+.*' \
-  | sed -E 's/-(alpha|beta|rc)\./~\1./' | sort -rV | tr '~' - | head -1)
-nix-update --version="$version" radicle-node-unstable --override-filename pkgs/by-name/ra/radicle-node-unstable/package.nix
diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index c864a51ea027..6a0799294cd6 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -16,11 +16,13 @@
   stdenv,
   xdg-utils,
   versionCheckHook,
+  nix-update-script,
 
   version ? "1.10.3",
   srcHash ? "sha256-xbVu+s4TQMc6fA8iUNq01y5lDxfC76Pwe6Z2rqA6C5Q=",
   cargoHash ? "sha256-zQ6XnDJt3pek0WzC0J8PY111LGuzZeSCZ1QxwYAhPWw=",
-  updateScript ? ./update.sh,
+  updateScriptExtraArgs ? [ ],
+  updateScript ? nix-update-script { extraArgs = updateScriptExtraArgs; },
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
diff --git a/pkgs/by-name/ra/radicle-node/update.sh b/pkgs/by-name/ra/radicle-node/update.sh
deleted file mode 100755
index 586dd95cc2fa..000000000000
--- a/pkgs/by-name/ra/radicle-node/update.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
-
-version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
-nix-update --version="$version" radicle-node
