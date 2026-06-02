From: "Fida Waseque Choudhury" <fida.waseque@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-cli: improve update script using official manifest
Date: Tue, 02 Jun 2026 08:20:18 +0000
Message-ID: <527047.patch.08f8dcbb4c49@nixpkgs.nixlore.dev>
In-Reply-To: <527047@nixpkgs.nixlore.dev>
References: <527047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527047/commits/08f8dcbb4c490729a5117e8abd3f94d8acd777f5
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-cli/package.nix |  27 ++--
 pkgs/by-name/an/antigravity-cli/update.py   | 166 ++++++++++++++++++++
 pkgs/by-name/an/antigravity-cli/update.sh   |  60 -------
 3 files changed, 176 insertions(+), 77 deletions(-)
 create mode 100755 pkgs/by-name/an/antigravity-cli/update.py
 delete mode 100755 pkgs/by-name/an/antigravity-cli/update.sh

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index d84ecef3db11..a83fba8a6e02 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -8,24 +8,24 @@
 
 let
   # Version and platform-specific data retrieved from Google's manifests
-  version = "1.0.3";
+  version = "1.0.4";
 
   sourceData = {
     "x86_64-linux" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/linux-x64/cli_linux_x64.tar.gz";
-      hash = "sha256-UM/b3TuXROHHx0dKMU0KtENNREmY+VAYKmxRWewu/ic=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-6410134369468416/linux-x64/cli_linux_x64.tar.gz";
+      hash = "sha256-bIfOdECzW1aumL4eAey1udyaGtb4T2120r39WNerlWY=";
     };
     "aarch64-linux" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/linux-arm/cli_linux_arm64.tar.gz";
-      hash = "sha256-Cp44KTj1wP85y6Z6oCOd1ylL2nTg1mDx7aJuv/Q7nBE=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-6410134369468416/linux-arm/cli_linux_arm64.tar.gz";
+      hash = "sha256-yOMfJ9f9wVOLs9oNsIoeFnbHfTuKs6DZ7C2djDKY3mo=";
     };
     "aarch64-darwin" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/darwin-arm/cli_mac_arm64.tar.gz";
-      hash = "sha256-lbf6dCJ7QhDNomfpi10Dhk9VShxAxTC0zsFIFpGlbtA=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-6410134369468416/darwin-arm/cli_mac_arm64.tar.gz";
+      hash = "sha256-Z88fWVF5Xci3FqamkgStUT2HT+dnybAnwMLwOFpVSUE=";
     };
     "x86_64-darwin" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/darwin-x64/cli_mac_x64.tar.gz";
-      hash = "sha256-B1zPkt4h3JN7ZWhin0iTQMCe+NhVvBGKWCLfKnBrZnw=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-6410134369468416/darwin-x64/cli_mac_x64.tar.gz";
+      hash = "sha256-4QzK0BItTcleh8a76D4TVdkj5H2mRxKYC0oho3M363I=";
     };
   };
 
@@ -67,14 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit sources;
-    updateScript = [
-      ./update.sh
-      version
-    ]
-    ++ lib.concatMap (system: [
-      system
-      sourceData.${system}.url
-    ]) (lib.attrNames sourceData);
+    updateScript = ./update.py;
   };
 
   meta = {
diff --git a/pkgs/by-name/an/antigravity-cli/update.py b/pkgs/by-name/an/antigravity-cli/update.py
new file mode 100755
index 000000000000..a04a98424421
--- /dev/null
+++ b/pkgs/by-name/an/antigravity-cli/update.py
@@ -0,0 +1,166 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3 nix
+
+import re
+import urllib.request
+import json
+import subprocess
+import sys
+import os
+import tempfile
+import hashlib
+
+# Manifest sources from Google Antigravity release API
+LATEST_VERSION_URL = "https://storage.googleapis.com/antigravity-public/antigravity-cli/latest"
+MANIFEST_BASE = "https://storage.googleapis.com/antigravity-public/antigravity-cli"
+
+# Mapping from Nixpkgs systems to Manifest's platform names
+PLATFORM_MAP = {
+    "x86_64-linux": "linux-x64",
+    "aarch64-linux": "linux-arm",
+    "x86_64-darwin": "darwin-x64",
+    "aarch64-darwin": "darwin-arm",
+}
+
+
+def fetch_text(url):
+    req = urllib.request.Request(
+        url, headers={"User-Agent": "Mozilla/5.0"}
+    )
+    with urllib.request.urlopen(req) as response:
+        return response.read().decode("utf-8").strip()
+
+
+def fetch_json(url):
+    return json.loads(fetch_text(url))
+
+
+def get_nix_hash(url, expected_sha512):
+    """Downloads, verifies sha512, unpacks, and returns the SRI hash of the directory content."""
+    with tempfile.TemporaryDirectory() as tmpdir:
+        archive_path = os.path.join(tmpdir, "archive.tar.gz")
+        unpack_path = os.path.join(tmpdir, "unpack")
+        os.makedirs(unpack_path)
+
+        # Download
+        print(f"  Downloading from {url}...")
+        req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
+        with (
+            urllib.request.urlopen(req) as response,
+            open(archive_path, "wb") as out_file,
+        ):
+            data = response.read()
+            # 1. Integrity Check: Verify SHA512 against manifest
+            actual_sha512 = hashlib.sha512(data).hexdigest()
+            if actual_sha512 != expected_sha512:
+                raise ValueError(f"SHA512 mismatch!\n  Expected: {expected_sha512}\n  Actual:   {actual_sha512}")
+
+            out_file.write(data)
+
+        # Unpack
+        subprocess.run(["tar", "-xzf", archive_path, "-C", unpack_path], check=True)
+
+        # 2. Sanity Check: Ensure the executable exists
+        if not os.path.exists(os.path.join(unpack_path, "antigravity")):
+            # Some platforms might have different names, check for it
+            items = os.listdir(unpack_path)
+            if "antigravity" not in items:
+                raise FileNotFoundError(f"Expected executable 'antigravity' not found in archive. Found: {items}")
+
+        # 3. Hash: Generate the nix directory hash
+        result = subprocess.run(
+            ["nix", "hash", "path", "--type", "sha256", unpack_path],
+            capture_output=True,
+            text=True,
+            check=True,
+        )
+        return result.stdout.strip()
+
+
+def main():
+    # Change directory to the script's directory so paths are relative
+    script_dir = os.path.dirname(os.path.abspath(__file__))
+    os.chdir(script_dir)
+
+    print("Checking for updates from Google Antigravity release API...")
+
+    # 1. Fetch the latest version string
+    try:
+        latest_version = fetch_text(LATEST_VERSION_URL)
+    except Exception as e:
+        print(f"Error fetching latest version: {e}", file=sys.stderr)
+        sys.exit(1)
+
+    # 2. Fetch the manifest for this version
+    try:
+        manifest = fetch_json(f"{MANIFEST_BASE}/{latest_version}/manifest.json")
+    except Exception as e:
+        print(f"Error fetching manifest for {latest_version}: {e}", file=sys.stderr)
+        sys.exit(1)
+
+    # Read the current package.nix
+    package_file = "package.nix"
+    if not os.path.exists(package_file):
+        print(f"Error: Could not find package.nix in {script_dir}", file=sys.stderr)
+        sys.exit(1)
+
+    with open(package_file, "r") as f:
+        content = f.read()
+
+    # Extract current version
+    version_match = re.search(r'version\s*=\s*"([^"]*)"', content)
+    if not version_match:
+        print(
+            "Error: Could not parse current version from package.nix", file=sys.stderr
+        )
+        sys.exit(1)
+
+    current_version = version_match.group(1)
+
+    if current_version == latest_version:
+        print(f"Already up to date (current version {current_version} is the latest).")
+        sys.exit(0)
+
+    print(f"New version found! Updating: {current_version} -> {latest_version}")
+
+    # 3. Update the version string in content
+    content = re.sub(
+        r'(version\s*=\s*")[^"]*(";)', f"\\g<1>{latest_version}\\g<2>", content
+    )
+
+    # 4. For each platform, fetch url and hash, and update sources
+    for nix_system, manifest_platform in PLATFORM_MAP.items():
+        print(f"Processing {nix_system} ({manifest_platform})...")
+
+        platform_data = manifest.get("platforms", {}).get(manifest_platform)
+        if not platform_data:
+            print(f"Error: Platform {manifest_platform} not found in manifest", file=sys.stderr)
+            sys.exit(1)
+
+        url = platform_data["url"]
+        expected_sha512 = platform_data["sha512"]
+
+        try:
+            sri_hash = get_nix_hash(url, expected_sha512)
+        except Exception as e:
+            print(f"Error processing {nix_system}: {e}", file=sys.stderr)
+            sys.exit(1)
+
+        # Regex to locate and replace URL and hash for this specific platform in package.nix
+        pattern = rf'("{nix_system}"\s*=\s*\{{[^}}]+url\s*=\s*")[^"]*(";[^}}]+hash\s*=\s*")[^"]*(";)'
+        replacement = f"\\g<1>{url}\\g<2>{sri_hash}\\g<3>"
+
+        new_content = re.sub(pattern, replacement, content, flags=re.DOTALL)
+        if new_content == content:
+            print(f"Warning: Could not find/replace source block for {nix_system}")
+        content = new_content
+
+    # Write the updated content back
+    with open(package_file, "w") as f:
+        f.write(content)
+
+    print(f"Successfully updated package.nix to version {latest_version}!")
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
deleted file mode 100755
index 3b1801dfd22f..000000000000
--- a/pkgs/by-name/an/antigravity-cli/update.sh
+++ /dev/null
@@ -1,60 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash common-updater-scripts coreutils curl gnutar nix
-# shellcheck shell=bash
-set -euo pipefail
-
-script_dir="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
-nixpkgs_root="$(realpath "$script_dir/../../../..")"
-package_file="$script_dir/package.nix"
-tmpdir="$(mktemp -d)"
-trap 'rm -rf "$tmpdir"' EXIT
-
-cd -- "$nixpkgs_root"
-
-if (( $# < 3 || ($# - 1) % 2 != 0 )); then
-  echo "Usage: $0 <version> [<system> <url>]..." >&2
-  exit 1
-fi
-
-version="$1"
-shift
-
-export NIXPKGS_ALLOW_UNFREE=1
-
-hash_url() {
-  local system="$1"
-  local url="$2"
-  local archive="$tmpdir/$system.tar.gz"
-  local unpack_dir="$tmpdir/$system-unpack"
-
-  mkdir -p "$unpack_dir"
-  curl -fsSL "$url" -o "$archive" || return
-  tar -xzf "$archive" -C "$unpack_dir" || return
-
-  if [[ ! -x "$unpack_dir/antigravity" ]]; then
-    echo "Expected executable 'antigravity' in $url" >&2
-    exit 1
-  fi
-
-  nix hash path --type sha256 "$unpack_dir"
-}
-
-while (( $# > 0 )); do
-  system="$1"
-  url="$2"
-  shift 2
-
-  if [[ "$url" != *"/antigravity-cli/$version-"* ]]; then
-    echo "URL for $system does not match package version $version: $url" >&2
-    exit 1
-  fi
-
-  echo "Hashing $system from $url"
-  hash="$(hash_url "$system" "$url")"
-  update-source-version antigravity-cli "$version" "$hash" \
-    --file="$package_file" \
-    --ignore-same-hash \
-    --ignore-same-version \
-    --source-key="sources.$system" \
-    --system="$system"
-done
