From: "Curious" <Curious@curious.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aerion: add update.sh
Date: Sun, 17 May 2026 14:52:07 +0000
Message-ID: <521267.patch.6f542178213c@nixpkgs.nixlore.dev>
In-Reply-To: <521267@nixpkgs.nixlore.dev>
References: <521267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521267/commits/6f542178213c3834d589f6493e718d37d55dcf24
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerion/package.nix |  5 +++++
 pkgs/by-name/ae/aerion/update.sh   | 33 ++++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100755 pkgs/by-name/ae/aerion/update.sh

diff --git a/pkgs/by-name/ae/aerion/package.nix b/pkgs/by-name/ae/aerion/package.nix
index 9b878de5518b..d4325f5ce8b6 100644
--- a/pkgs/by-name/ae/aerion/package.nix
+++ b/pkgs/by-name/ae/aerion/package.nix
@@ -88,6 +88,11 @@ buildGoModule {
     ''
   );
 
+  passthru = {
+    inherit frontend;
+    updateScript = ./update.sh;
+  };
+
   meta = {
     description = "An Open Source Lightweight E-Mail Client";
     homepage = "https://github.com/hkdb/aerion";
diff --git a/pkgs/by-name/ae/aerion/update.sh b/pkgs/by-name/ae/aerion/update.sh
new file mode 100755
index 000000000000..b07f4e73f5ed
--- /dev/null
+++ b/pkgs/by-name/ae/aerion/update.sh
@@ -0,0 +1,33 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix nix-update nix-prefetch-scripts common-updater-scripts
+
+set -euo pipefail
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+aerion_creds_file="$nixpkgs/pkgs/by-name/ae/aerion-creds/package.nix"
+
+version=$(list-git-tags --url=https://github.com/hkdb/aerion \
+  | grep -oP '^v\d+\.\d+\.\d+$' \
+  | sed 's/^v//' \
+  | sort -V \
+  | tail -1)
+
+echo "Updating aerion and aerion-creds to v$version"
+
+# Update version in creds file
+sed -i "s/version = \".*\";/version = \"$version\";/" "$aerion_creds_file"
+
+# Update creds binary hashes
+for arch in x86_64 aarch64; do
+    url="https://github.com/hkdb/aerion/releases/download/v$version/flathub-build-env-v$version-linux-$arch"
+    echo "  Fetching creds hash for $arch..."
+    hash=$(nix-prefetch-url --type sha256 "$url")
+    sri_hash=$(nix-hash --to-sri --type sha256 "$hash")
+    sed -i "s|\"$arch\" = \"sha256-[^\"]*\";|\"$arch\" = \"$sri_hash\";|" "$aerion_creds_file"
+done
+
+# Update main package (handles version, source hash, npmDepsHash, vendorHash)
+cd "$nixpkgs"
+nix-update --version="$version" --subpackage frontend aerion
+
+echo "Done!"
