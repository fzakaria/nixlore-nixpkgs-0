From: "DarkGuibrine" <me@darkgui.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] keyguard: refresh the vendored crate hashes in update.sh
Date: Sat, 28 Nov 2026 21:27:04 +0000
Message-ID: <594729.patch.dd13f6c96bdd@nixpkgs.nixlore.dev>
In-Reply-To: <594729@nixpkgs.nixlore.dev>
References: <594729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594729/commits/dd13f6c96bdd23095c9ef2de061db736ffe7f473
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
(cherry picked from commit 2e6c93db5c66917b2e473e38c601b99e9d7934b5)
---
 pkgs/by-name/ke/keyguard/package.nix | 15 +++++++++++----
 pkgs/by-name/ke/keyguard/update.sh   | 23 +++++++++++++++++++++++
 2 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index e86e1663f261..2c4a87a0ab23 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -39,18 +39,21 @@ let
   };
 
   # the helpers are built by gradle, so their crates are vendored
-  # (util/crypto has its own lockfile)
+  # (util/crypto has its own lockfile). update.sh refreshes these hashes.
+  rootCargoHash = "sha256-isaQJqmn5uVwTWamrxLPmaf7QEPrjYZMuAvr2RbLOWc=";
+  cryptoCargoHash = "sha256-Xq8sPC9WL5RfLCTnvfdbr5JmqmBEB0tnal+Mfcpu7VA=";
+
   rootCargoVendor = rustPlatform.fetchCargoVendor {
     pname = "keyguard-cargo-deps";
     inherit src version;
-    hash = "sha256-isaQJqmn5uVwTWamrxLPmaf7QEPrjYZMuAvr2RbLOWc=";
+    hash = rootCargoHash;
   };
 
   cryptoCargoVendor = rustPlatform.fetchCargoVendor {
     pname = "keyguard-crypto-cargo-deps";
     inherit src version;
     cargoRoot = "util/crypto/rust";
-    hash = "sha256-Xq8sPC9WL5RfLCTnvfdbr5JmqmBEB0tnal+Mfcpu7VA=";
+    hash = cryptoCargoHash;
   };
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -175,7 +178,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    # used by update.sh to refresh the hashes above
+    inherit rootCargoVendor cryptoCargoVendor;
+    updateScript = ./update.sh;
+  };
 
   meta = {
     description = "Third-party client for the Bitwarden platform and KeePass databases";
diff --git a/pkgs/by-name/ke/keyguard/update.sh b/pkgs/by-name/ke/keyguard/update.sh
index 872efbf61632..b7c6bb9a108d 100755
--- a/pkgs/by-name/ke/keyguard/update.sh
+++ b/pkgs/by-name/ke/keyguard/update.sh
@@ -5,6 +5,8 @@ set -eou pipefail
 
 ROOT="$(dirname "$(readlink -f "$0")")"
 
+export NIXPKGS_ALLOW_UNFREE=1
+
 latest=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL https://api.github.com/repos/AChep/keyguard-app/releases/latest)
 latestTag=$(echo "$latest" | jq -r ".tag_name")
 latestName=$(echo "$latest" | jq -r ".name")
@@ -25,4 +27,25 @@ update-source-version keyguard $latestVersion $hash
 
 sed -i 's/tag = "r[0-9]\+\(\.[0-9]\+\)\?";/tag = "'"$latestTag"'";/g' "$ROOT/package.nix"
 
+# The vendored crates follow Cargo.lock, so their hashes change with the
+# source. An empty hash makes Nix report the correct one.
+refresh-cargo-hash() {
+    local attr=$1 name=$2 found
+
+    sed -i "s|^  ${name} = \"sha256-[^\"]*\";|  ${name} = \"\";|" "$ROOT/package.nix"
+
+    found=$(nix-build --no-out-link -A "keyguard.passthru.${attr}" 2>&1 \
+        | sed -n 's/^ *got: \(sha256-[^ ]*\)$/\1/p' | tail -n 1) || true
+    if [[ -z "$found" ]]; then
+        echo "error: could not determine the hash of $attr" >&2
+        exit 1
+    fi
+
+    sed -i "s|^  ${name} = \"\";|  ${name} = \"${found}\";|" "$ROOT/package.nix"
+    echo "updated $name = $found"
+}
+
+refresh-cargo-hash rootCargoVendor rootCargoHash
+refresh-cargo-hash cryptoCargoVendor cryptoCargoHash
+
 $(nix-build -A keyguard.mitmCache.updateScript)
