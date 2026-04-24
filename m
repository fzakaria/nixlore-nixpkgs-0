From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] radicle-desktop: add updateScript
Date: Fri, 24 Apr 2026 09:45:33 +0000
Message-ID: <513038.patch.06b12eda7aa8@nixpkgs.nixlore.dev>
In-Reply-To: <513038@nixpkgs.nixlore.dev>
References: <513038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513038/commits/06b12eda7aa8311755adb85d3fc8ac37ae8a3802
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c12723e54a107c52491b76988ee9a070eaf0067a)
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 5 ++++-
 pkgs/by-name/ra/radicle-desktop/update.sh   | 5 +++++
 2 files changed, 9 insertions(+), 1 deletion(-)
 create mode 100755 pkgs/by-name/ra/radicle-desktop/update.sh

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index eb43710b0d40..2e116fa9f91d 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -117,7 +117,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook postCheck
   '';
 
-  passthru.env = finalAttrs.env;
+  passthru = {
+    inherit (finalAttrs) env;
+    updateScript = ./update.sh;
+  };
 
   meta = {
     description = "Radicle desktop app";
diff --git a/pkgs/by-name/ra/radicle-desktop/update.sh b/pkgs/by-name/ra/radicle-desktop/update.sh
new file mode 100755
index 000000000000..4d1916a56aec
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-desktop/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
+
+version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
+nix-update --version="$version" radicle-desktop
