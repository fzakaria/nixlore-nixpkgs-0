From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.apfs: add passthru.updateScript
Date: Sun, 14 Sep 2025 14:14:48 +0000
Message-ID: <442915.patch.759f74ae9c5e@nixpkgs.nixlore.dev>
In-Reply-To: <442915@nixpkgs.nixlore.dev>
References: <442915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442915/commits/759f74ae9c5e3e1b9da6b266014815d27536f8e8
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a custom update script because normal update scripts can't handle the special version, which includes the kernel version.
The simple solution of not including the kernel version in the package version was not accepted for some reason.
---
 pkgs/os-specific/linux/apfs/default.nix |  7 ++++++-
 pkgs/os-specific/linux/apfs/update.sh   | 21 +++++++++++++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/os-specific/linux/apfs/update.sh

diff --git a/pkgs/os-specific/linux/apfs/default.nix b/pkgs/os-specific/linux/apfs/default.nix
index 092c729a5b5c..d30923ebc82a 100644
--- a/pkgs/os-specific/linux/apfs/default.nix
+++ b/pkgs/os-specific/linux/apfs/default.nix
@@ -30,7 +30,12 @@ stdenv.mkDerivation {
     "INSTALL_MOD_PATH=$(out)"
   ];
 
-  passthru.tests.apfs = nixosTests.apfs;
+  passthru = {
+    tests.apfs = nixosTests.apfs;
+
+    inherit tag;
+    updateScript = ./update.sh;
+  };
 
   meta = with lib; {
     description = "APFS module for linux";
diff --git a/pkgs/os-specific/linux/apfs/update.sh b/pkgs/os-specific/linux/apfs/update.sh
new file mode 100755
index 000000000000..855621587e17
--- /dev/null
+++ b/pkgs/os-specific/linux/apfs/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p ripgrep common-updater-scripts
+
+set -xeu -o pipefail
+
+PACKAGE_DIR="$(realpath "$(dirname "$0")")"
+cd "$PACKAGE_DIR/.."
+while ! test -f default.nix; do cd .. ; done
+NIXPKGS_DIR="$PWD"
+
+latest_version="$(
+  list-git-tags --url=https://github.com/linux-apfs/linux-apfs-rw \
+  | sort --version-sort \
+  | tail -n1
+)"
+
+latest_version_no_v_prefix="${latest_version#"v"}"
+
+cd "$NIXPKGS_DIR"
+update-source-version linuxPackages.apfs "$latest_version_no_v_prefix" \
+  --version-key=tag
