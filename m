From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfid: add custom update script
Date: Wed, 18 Nov 2026 17:55:16 +0000
Message-ID: <590012.patch.56a31cfa620b@nixpkgs.nixlore.dev>
In-Reply-To: <590012@nixpkgs.nixlore.dev>
References: <590012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590012/commits/56a31cfa620b3134254ac20b3956e49a0f3562e0
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfid/package.nix |  2 ++
 pkgs/by-name/pd/pdfid/update.sh   | 26 ++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100755 pkgs/by-name/pd/pdfid/update.sh

diff --git a/pkgs/by-name/pd/pdfid/package.nix b/pkgs/by-name/pd/pdfid/package.nix
index 8486a9814095..cff5d1e0c1a0 100644
--- a/pkgs/by-name/pd/pdfid/package.nix
+++ b/pkgs/by-name/pd/pdfid/package.nix
@@ -33,6 +33,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Scan a file to look for certain PDF keywords";
     homepage = "https://blog.didierstevens.com/programs/pdf-tools/";
diff --git a/pkgs/by-name/pd/pdfid/update.sh b/pkgs/by-name/pd/pdfid/update.sh
new file mode 100755
index 000000000000..7f6b63ca9f21
--- /dev/null
+++ b/pkgs/by-name/pd/pdfid/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p nix common-updater-scripts coreutils curl gnugrep gnused
+
+set -euo pipefail
+
+NIXPKGS_DIR="$PWD"
+
+RELEASES=$(
+    curl -fsSL --compressed https://didierstevens.com/files/software/ |
+        grep -o 'href="pdfid_v.*\.zip"' |
+        sed -rn 's/href="pdfid_v(.*)\.zip"/\1/p' |
+        sed 's/_/./g' |
+        sort -uV
+)
+
+LATEST_VERSION=$(echo "$RELEASES" | tail -1)
+OLD_VERSION=${UPDATE_NIX_OLD_VERSION:-$(nix eval --raw -f "$NIXPKGS_DIR" pdfid.version)}
+
+if [[ "$OLD_VERSION" == "$LATEST_VERSION" ]]; then
+    echo "Pdfid is up-to-date: $OLD_VERSION"
+    exit 0
+fi
+
+>&2 echo "Updating Pdfid from $OLD_VERSION to $LATEST_VERSION."
+
+update-source-version "${UPDATE_NIX_ATTR_PATH:-pdfid}" "$LATEST_VERSION"
