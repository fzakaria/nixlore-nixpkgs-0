From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] calibre: add custom updateScript
Date: Tue, 08 Dec 2026 09:32:07 +0000
Message-ID: <599133.patch.82c9ce4e563b@nixpkgs.nixlore.dev>
In-Reply-To: <599133@nixpkgs.nixlore.dev>
References: <599133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599133/commits/82c9ce4e563b774e31834f854198fbff1329bdf2
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* inspired from `hamrs-pro`, which will update src hashes across all
  platforms
---
 pkgs/by-name/ca/calibre/package.nix |  4 +---
 pkgs/by-name/ca/calibre/update.sh   | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/by-name/ca/calibre/update.sh

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 827cea457f76..cc001ccd91c0 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -69,9 +69,7 @@ let
   # `calibre --version` drops a trailing `.0`, so check against a binary reporting the full version
   versionCheckProgram = "${placeholder "out"}/bin/ebook-convert";
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--url=https://github.com/kovidgoyal/calibre" ];
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     homepage = "https://calibre-ebook.com";
diff --git a/pkgs/by-name/ca/calibre/update.sh b/pkgs/by-name/ca/calibre/update.sh
new file mode 100755
index 000000000000..d64ec278b42e
--- /dev/null
+++ b/pkgs/by-name/ca/calibre/update.sh
@@ -0,0 +1,22 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix-update common-updater-scripts nix jq
+
+set -euo pipefail
+
+current=$(nix-instantiate --eval -E "with import ./. {}; calibre.version or (lib.getVersion calibre)" | tr -d '"')
+latest=$(curl -sL https://api.github.com/repos/kovidgoyal/calibre/releases/latest | jq --raw-output .tag_name | tr -d "v")
+
+if [[ "$current" == "$latest" ]]; then
+    echo "package is up-to-date: $current"
+    exit 0
+fi
+
+update-source-version calibre "$latest" || true
+
+for system in \
+    x86_64-linux \
+    aarch64-linux \
+    aarch64-darwin; do
+    hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix-instantiate --eval -E "with import ./. {}; calibre.src.url" --system "$system" | tr -d '"')))
+    update-source-version calibre "$latest" "$hash" --system=$system --ignore-same-version
+done
