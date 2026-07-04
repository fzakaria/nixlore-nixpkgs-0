From: "bornav" <borna.vincek1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openshell: externalize checksums to versions.json with update script
Date: Sat, 04 Jul 2026 16:03:00 +0000
Message-ID: <538424.patch.3674801c2eea@nixpkgs.nixlore.dev>
In-Reply-To: <538424@nixpkgs.nixlore.dev>
References: <538424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538424/commits/3674801c2eea46ef5c918996f0867f9d22ddb2b4
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move checksums from hardcoded values in package.nix to a separate
versions.json file. This makes it easier to update checksums for new
releases.

A new update-checksums.sh script can fetch checksums from GitHub
releases and update versions.json automatically.

Usage: ./update-checksums.sh <version>
---
 pkgs/by-name/op/openshell/package.nix         |  33 ++----
 pkgs/by-name/op/openshell/update-checksums.sh | 100 ++++++++++++++++++
 pkgs/by-name/op/openshell/versions.json       |  22 ++++
 3 files changed, 131 insertions(+), 24 deletions(-)
 create mode 100755 pkgs/by-name/op/openshell/update-checksums.sh
 create mode 100644 pkgs/by-name/op/openshell/versions.json

diff --git a/pkgs/by-name/op/openshell/package.nix b/pkgs/by-name/op/openshell/package.nix
index 6af52bf078a2..da46fc1d469c 100644
--- a/pkgs/by-name/op/openshell/package.nix
+++ b/pkgs/by-name/op/openshell/package.nix
@@ -10,30 +10,14 @@ let
   version = "0.0.76";
   baseUrl = "https://github.com/${repo}/releases/download/v${version}";
 
-  # ── Checksums ──────────────────────────────────────────────────────────
-  # Update these from the release checksum files:
-  #   openshell-checksums-sha256.txt
-  #   openshell-gateway-checksums-sha256.txt
-  #   openshell-sandbox-checksums-sha256.txt
+  versionsData = builtins.fromJSON (builtins.readFile ./versions.json);
+  versionData = versionsData.${version} or (throw "No checksums found for version ${version}");
+
   checksums = {
-    main = {
-      x86_64-linux = "dacdc2a0dcc31b5006276b2d810399bd8482f87fecef47f2fee882e280ae11c4";
-      aarch64-linux = "174b2b8291b8c2825a4fbc6c9c6e9cf7f428ec566fcab5f34d4eca78012e052d";
-      aarch64-darwin = "f4a95d117569f515363fb61337d108cde4cae84e0f6b32bfc8821796d8979e3b";
-    };
-    gateway = {
-      x86_64-linux = "9de752d60bc3b2a5076c8378794f5921769708b27f2a026f6d9314379039a73d";
-      aarch64-linux = "e6d11b6dc3396bd97eaebbfd5a362573d0618fc24c64113e9e5ae6b7ab7e8e56";
-    };
-    sandbox = {
-      x86_64-linux = "fe199994d94e19bebe055168446ad674d8396465aa2e880aaa8ecf5c3db0a24c";
-      aarch64-linux = "c678fd85c7671ee9a2be1b1b74e9284e6f8b545b735db63b4747f49a5d204e11";
-    };
-    driver = {
-      x86_64-linux = "7be64f2009c2989b48a5ba515fec99f6bdd781a207303bf2025fb310807bf6e0";
-      aarch64-linux = "e3ff330edbeef1dc89d49c92548ba35b4599846a76ce6c2fbae1b6d2da4dfbd5";
-      aarch64-darwin = "c3326a40f11353d2cb908b8f0db1ffdf67804c66ae549405bfb96965446a5e56";
-    };
+    main = versionData.main or (throw "No main checksums for version ${version}");
+    gateway = versionData.gateway or { };
+    sandbox = versionData.sandbox or { };
+    driver = versionData.driver or (throw "No driver checksums for version ${version}");
   };
 
   # ── Architecture / platform mapping ────────────────────────────────────
@@ -124,6 +108,7 @@ in
 stdenv.mkDerivation {
   pname = "openshell";
   inherit version;
+  strictDeps = true;
 
   # No source needed — everything is fetched via fetchurl above.
   # We use a dummy file and override unpackPhase to skip extraction.
@@ -141,7 +126,6 @@ stdenv.mkDerivation {
   meta = {
     changelog = "https://github.com/${repo}/releases/tag/v${version}";
     description = "Safe, private runtime for autonomous AI agents";
-    homepage = "https://docs.nvidia.com/openshell/index.html";
     longDescription = ''
       NVIDIA OpenShell is an open source runtime to build and deploy autonomous,
       self-evolving agents more safely. OpenShell sits between your agent and
@@ -149,6 +133,7 @@ stdenv.mkDerivation {
       see and do, and where inference goes. It enables claws to run in isolated
       sandboxes, with fine-grained control over privacy and security.
     '';
+    homepage = "https://docs.nvidia.com/openshell/index.html";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       wishstudio
diff --git a/pkgs/by-name/op/openshell/update-checksums.sh b/pkgs/by-name/op/openshell/update-checksums.sh
new file mode 100755
index 000000000000..25ce484aea2a
--- /dev/null
+++ b/pkgs/by-name/op/openshell/update-checksums.sh
@@ -0,0 +1,100 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+REPO="NVIDIA/OpenShell"
+BASE_URL="https://github.com/${REPO}/releases/download"
+VERSIONS_FILE="$(dirname "$0")/versions.json"
+
+usage() {
+  echo "Usage: $0 <version>"
+  echo ""
+  echo "Fetches SHA256 checksums from GitHub releases and updates versions.json."
+  exit 1
+}
+
+[[ $# -lt 1 ]] && usage
+
+VERSION="$1"
+echo "Fetching checksums for version ${VERSION}..."
+
+TMPDIR=$(mktemp -d)
+trap 'rm -rf "$TMPDIR"' EXIT
+
+checksum_files=(
+  "openshell-checksums-sha256.txt"
+  "openshell-gateway-checksums-sha256.txt"
+  "openshell-sandbox-checksums-sha256.txt"
+)
+
+for file in "${checksum_files[@]}"; do
+  url="${BASE_URL}/v${VERSION}/${file}"
+  echo "  Downloading ${file}..."
+  if ! curl -sL -o "${TMPDIR}/${file}" "$url"; then
+    echo "ERROR: Failed to download ${url}"
+    exit 1
+  fi
+done
+
+export VERSIONS_FILE VERSION TMPDIR
+
+# Use python3 to parse all checksum files and write JSON
+python3 -c '
+import json
+import os
+
+versions_file = os.environ["VERSIONS_FILE"]
+version = os.environ["VERSION"]
+tmpdir = os.environ["TMPDIR"]
+
+platform_map = {
+    "openshell-x86_64-unknown-linux-musl.tar.gz": ("main", "x86_64-linux"),
+    "openshell-aarch64-unknown-linux-musl.tar.gz": ("main", "aarch64-linux"),
+    "openshell-aarch64-apple-darwin.tar.gz": ("main", "aarch64-darwin"),
+    "openshell-driver-vm-x86_64-unknown-linux-gnu.tar.gz": ("driver", "x86_64-linux"),
+    "openshell-driver-vm-aarch64-unknown-linux-gnu.tar.gz": ("driver", "aarch64-linux"),
+    "openshell-driver-vm-aarch64-apple-darwin.tar.gz": ("driver", "aarch64-darwin"),
+    "openshell-gateway-x86_64-unknown-linux-gnu.tar.gz": ("gateway", "x86_64-linux"),
+    "openshell-gateway-aarch64-unknown-linux-gnu.tar.gz": ("gateway", "aarch64-linux"),
+    "openshell-sandbox-x86_64-unknown-linux-gnu.tar.gz": ("sandbox", "x86_64-linux"),
+    "openshell-sandbox-aarch64-unknown-linux-gnu.tar.gz": ("sandbox", "aarch64-linux"),
+}
+
+checksums = {}
+
+for checksum_file in ["openshell-checksums-sha256.txt", "openshell-gateway-checksums-sha256.txt", "openshell-sandbox-checksums-sha256.txt"]:
+    filepath = os.path.join(tmpdir, checksum_file)
+    if not os.path.exists(filepath):
+        continue
+    with open(filepath) as f:
+        for line in f:
+            parts = line.strip().split("  ", 1)
+            if len(parts) != 2:
+                continue
+            hash_val, filename = parts
+            if filename in platform_map:
+                category, platform = platform_map[filename]
+                checksums[(category, platform)] = hash_val
+
+if os.path.exists(versions_file):
+    with open(versions_file) as f:
+        data = json.load(f)
+else:
+    data = {}
+
+entry = {}
+for (category, platform), hash_val in sorted(checksums.items()):
+    if category not in entry:
+        entry[category] = {}
+    entry[category][platform] = hash_val
+
+data[version] = entry
+
+with open(versions_file, "w") as f:
+    json.dump(data, f, indent=2)
+    f.write("\n")
+
+print(f"  Written {len(checksums)} checksums to {versions_file}")
+'
+
+echo ""
+echo "Done! Update package.nix to version ${VERSION}."
diff --git a/pkgs/by-name/op/openshell/versions.json b/pkgs/by-name/op/openshell/versions.json
new file mode 100644
index 000000000000..0865d0eb5630
--- /dev/null
+++ b/pkgs/by-name/op/openshell/versions.json
@@ -0,0 +1,22 @@
+{
+  "0.0.76": {
+    "main": {
+      "x86_64-linux": "dacdc2a0dcc31b5006276b2d810399bd8482f87fecef47f2fee882e280ae11c4",
+      "aarch64-linux": "174b2b8291b8c2825a4fbc6c9c6e9cf7f428ec566fcab5f34d4eca78012e052d",
+      "aarch64-darwin": "f4a95d117569f515363fb61337d108cde4cae84e0f6b32bfc8821796d8979e3b"
+    },
+    "gateway": {
+      "x86_64-linux": "9de752d60bc3b2a5076c8378794f5921769708b27f2a026f6d9314379039a73d",
+      "aarch64-linux": "e6d11b6dc3396bd97eaebbfd5a362573d0618fc24c64113e9e5ae6b7ab7e8e56"
+    },
+    "sandbox": {
+      "x86_64-linux": "fe199994d94e19bebe055168446ad674d8396465aa2e880aaa8ecf5c3db0a24c",
+      "aarch64-linux": "c678fd85c7671ee9a2be1b1b74e9284e6f8b545b735db63b4747f49a5d204e11"
+    },
+    "driver": {
+      "x86_64-linux": "7be64f2009c2989b48a5ba515fec99f6bdd781a207303bf2025fb310807bf6e0",
+      "aarch64-linux": "e3ff330edbeef1dc89d49c92548ba35b4599846a76ce6c2fbae1b6d2da4dfbd5",
+      "aarch64-darwin": "c3326a40f11353d2cb908b8f0db1ffdf67804c66ae549405bfb96965446a5e56"
+    }
+  }
+}
