From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radicle-node-unstable: move out of top-level, fix unstable updater script
Date: Thu, 20 Aug 2026 23:10:37 +0000
Message-ID: <554855.patch.bcfbc66b6c48@nixpkgs.nixlore.dev>
In-Reply-To: <554855@nixpkgs.nixlore.dev>
References: <554855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554855/commits/bcfbc66b6c48c685fce3f98222bc633d4b3af03a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-node-unstable/package.nix        | 8 ++++++++
 pkgs/by-name/ra/radicle-node-unstable/update-unstable.sh | 6 ++++++
 pkgs/by-name/ra/radicle-node/unstable.nix                | 8 --------
 pkgs/by-name/ra/radicle-node/update-unstable.sh          | 6 ------
 pkgs/top-level/all-packages.nix                          | 2 --
 5 files changed, 14 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/ra/radicle-node-unstable/package.nix
 create mode 100755 pkgs/by-name/ra/radicle-node-unstable/update-unstable.sh
 delete mode 100644 pkgs/by-name/ra/radicle-node/unstable.nix
 delete mode 100755 pkgs/by-name/ra/radicle-node/update-unstable.sh

diff --git a/pkgs/by-name/ra/radicle-node-unstable/package.nix b/pkgs/by-name/ra/radicle-node-unstable/package.nix
new file mode 100644
index 000000000000..e4b98a70f3be
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-node-unstable/package.nix
@@ -0,0 +1,8 @@
+{ radicle-node }:
+
+radicle-node.override {
+  version = "1.10.1";
+  srcHash = "sha256-F+64o9z/al0iaLFyQHAYk/3jjf5T0FdgqaU3nEWIheg=";
+  cargoHash = "sha256-TLffetbkVwIbUDoI+96T99+lfYu2SIpGtwC0DbuJXnU=";
+  updateScript = ./update-unstable.sh;
+}
diff --git a/pkgs/by-name/ra/radicle-node-unstable/update-unstable.sh b/pkgs/by-name/ra/radicle-node-unstable/update-unstable.sh
new file mode 100755
index 000000000000..5f5522f11ebb
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-node-unstable/update-unstable.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gnugrep gnused common-updater-scripts nix-update
+
+version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+.*' \
+  | sed -E 's/-(alpha|beta|rc)\./~\1./' | sort -rV | tr '~' - | head -1)
+nix-update --version="$version" radicle-node-unstable --override-filename pkgs/by-name/ra/radicle-node-unstable/package.nix
diff --git a/pkgs/by-name/ra/radicle-node/unstable.nix b/pkgs/by-name/ra/radicle-node/unstable.nix
deleted file mode 100644
index e4b98a70f3be..000000000000
--- a/pkgs/by-name/ra/radicle-node/unstable.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ radicle-node }:
-
-radicle-node.override {
-  version = "1.10.1";
-  srcHash = "sha256-F+64o9z/al0iaLFyQHAYk/3jjf5T0FdgqaU3nEWIheg=";
-  cargoHash = "sha256-TLffetbkVwIbUDoI+96T99+lfYu2SIpGtwC0DbuJXnU=";
-  updateScript = ./update-unstable.sh;
-}
diff --git a/pkgs/by-name/ra/radicle-node/update-unstable.sh b/pkgs/by-name/ra/radicle-node/update-unstable.sh
deleted file mode 100755
index bdb3c69b58d9..000000000000
--- a/pkgs/by-name/ra/radicle-node/update-unstable.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnugrep gnused common-updater-scripts nix-update
-
-version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+.*' \
-  | sed -E 's/-(alpha|beta|rc)\./~\1./' | sort -rV | tr '~' - | head -1)
-nix-update --version="$version" radicle-node-unstable --override-filename pkgs/by-name/ra/radicle-node/unstable.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 084ecb170066..44d7919b7975 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10861,8 +10861,6 @@ with pkgs;
 
   openbsd = recurseIntoAttrs (callPackage ../os-specific/bsd/openbsd { });
 
-  radicle-node-unstable = callPackage ../by-name/ra/radicle-node/unstable.nix { };
-
   olivetin-3k = callPackage ../by-name/ol/olivetin/3k.nix { };
 
   newlib-nano = newlib.override {
