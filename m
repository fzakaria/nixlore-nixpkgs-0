From: "brubsby" <brubsbybrubsby@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gwnum: init at 31.01b02
Date: Sat, 20 Dec 2025 02:33:47 +0000
Message-ID: <472590.patch.398bf1719308@nixpkgs.nixlore.dev>
In-Reply-To: <472590@nixpkgs.nixlore.dev>
References: <472590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472590/commits/398bf1719308ae7ca28cde3ede0126d7fb9e15e5
X-GitHub-Login: brubsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwnum/package.nix | 67 +++++++++++++++++++++++++++++++
 pkgs/by-name/gw/gwnum/update.sh   | 67 +++++++++++++++++++++++++++++++
 2 files changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/gw/gwnum/package.nix
 create mode 100755 pkgs/by-name/gw/gwnum/update.sh

diff --git a/pkgs/by-name/gw/gwnum/package.nix b/pkgs/by-name/gw/gwnum/package.nix
new file mode 100644
index 000000000000..e0eee47a0b65
--- /dev/null
+++ b/pkgs/by-name/gw/gwnum/package.nix
@@ -0,0 +1,67 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  unzip,
+  gmp,
+  version ? "31.01b02",
+  hash ? "sha256-TttiqcMY/8+Vf4SF31B2/sMrRmUzfLR6Xu26Y5McEfM=",
+}:
+
+let
+  versionMatch = builtins.match "([0-9]+)\\.([0-9]+)[.b]([0-9]+)" version;
+  major =
+    if versionMatch != null then
+      lib.elemAt versionMatch 0
+    else
+      throw "Invalid version format: ${version}";
+  rawMinor = lib.elemAt versionMatch 1;
+  rawPatch = lib.elemAt versionMatch 2;
+
+  minor = toString (lib.toIntBase10 rawMinor);
+  paddedMinor = lib.fixedWidthString 2 "0" minor;
+  patch = lib.fixedWidthString 2 "0" rawPatch;
+in
+stdenv.mkDerivation {
+  pname = "gwnum";
+  inherit version;
+
+  src = fetchurl {
+    urls = [
+      "https://download.mersenne.ca/gimps/v${major}/${major}.${minor}/p95v${major}${paddedMinor}b${patch}.source.zip"
+      "https://download.mersenne.ca/gimps/v${major}/_pre-release/p95v${major}${paddedMinor}b${patch}.source.zip"
+    ];
+    inherit hash;
+  };
+
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [ gmp ];
+
+  sourceRoot = "gwnum";
+  makefile = "make64";
+
+  passthru.updateScript = ./update.sh;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib $out/include
+    cp gwnum.a $out/lib/libgwnum.a
+    cp *.h $out/include/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "High-performance library for modular arithmetic on very large numbers";
+    longDescription = ''
+      The gwnum library is a high-performance modular arithmetic library specifically optimized for Intel processors. It enables extremely fast multiplication, addition, and subtraction on very large numbers (up to 1.1 billion bits) by utilizing highly optimized Fast Fourier Transforms (FFTs) and core routines written in Intel assembly code. While it is a general-purpose library for large-number modular arithmetic, it is primarily known for its use in the Great Internet Mersenne Prime Search (GIMPS) and the Prime95/MPrime software, where it provides the heavy-lifting for primality testing on numbers of the form k*b^n+c.
+    '';
+    homepage = "https://www.mersenne.org/";
+    # Unfree, because of a license requirement to share prize money if you find
+    # a suitable Mersenne prime using the library. http://www.mersenne.org/legal/#EULA
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ brubsby ];
+  };
+}
diff --git a/pkgs/by-name/gw/gwnum/update.sh b/pkgs/by-name/gw/gwnum/update.sh
new file mode 100755
index 000000000000..e0064acf05a1
--- /dev/null
+++ b/pkgs/by-name/gw/gwnum/update.sh
@@ -0,0 +1,67 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+PACKAGE_DIR="pkgs/by-name/gw/gwnum"
+PACKAGE_FILE="$PACKAGE_DIR/package.nix"
+GIMPS_URL="https://download.mersenne.ca/gimps/"
+
+echo "Scanning $GIMPS_URL for the latest major version..."
+LATEST_MAJOR=$(curl -s "$GIMPS_URL" | grep -oP 'v\K[0-9]+' | sort -rn | head -n 1)
+
+MAJOR_URL="${GIMPS_URL}v${LATEST_MAJOR}/"
+echo "Checking $MAJOR_URL for minor versions..."
+
+LATEST_MINOR_DIR=$(curl -s "$MAJOR_URL" | \
+    grep -oP 'href="/gimps/v[0-9]+/([^"]+)"' | \
+    cut -d'"' -f2 | \
+    rev | cut -d/ -f1 | rev | \
+    grep -vE "parent|http" | \
+    sort -V | \
+    tail -n 1)
+
+if [[ -z "$LATEST_MINOR_DIR" ]]; then
+    echo "Could not find any minor version directories in $MAJOR_URL"
+    exit 1
+fi
+
+BASE_URL="https://download.mersenne.ca/gimps/v$LATEST_MAJOR/${LATEST_MINOR_DIR}/"
+
+echo "Checking $BASE_URL for the latest source zip..."
+LATEST_FILE=$(curl -s "$BASE_URL" | grep -oP 'p95v[0-9]+b[0-9]+\.source\.zip' | sort -V | tail -n 1)
+
+if [[ -z "$LATEST_FILE" ]]; then
+    echo "Could not find any source zips at $BASE_URL"
+    exit 1
+fi
+
+REGEX="p95v([0-9]+)b([0-9]+)\.source\.zip"
+if [[ $LATEST_FILE =~ $REGEX ]]; then
+    MAJOR_MINOR_RAW="${BASH_REMATCH[1]}"
+    PATCH_RAW="${BASH_REMATCH[2]}"
+
+    if [[ ! "$MAJOR_MINOR_RAW" == "$LATEST_MAJOR"* ]]; then
+        echo "Error: File major version mismatch ($MAJOR_MINOR_RAW vs $LATEST_MAJOR)"
+        exit 1
+    fi
+
+    MINOR_PADDED="${MAJOR_MINOR_RAW#$LATEST_MAJOR}"
+
+    NEW_VERSION="${LATEST_MAJOR}.${MINOR_PADDED}b${PATCH_RAW}"
+else
+    echo "Failed to parse filename components from $LATEST_FILE"
+    exit 1
+fi
+
+echo "Latest Version detected: $NEW_VERSION"
+
+NEW_URL="${BASE_URL}${LATEST_FILE}"
+echo "Fetching new hash from $NEW_URL..."
+NEW_HASH=$(nix-prefetch-url "$NEW_URL")
+NEW_HASH_SRI=$(nix hash convert --hash-algo sha256 --to sri "$NEW_HASH")
+
+echo "Updating $PACKAGE_FILE..."
+
+sed -i 's/version ? "[^"]*"/version ? "'$NEW_VERSION'"/' "$PACKAGE_FILE"
+sed -i 's|hash ? "[^"]*"|hash ? "'$NEW_HASH_SRI'"|' "$PACKAGE_FILE"
+
+echo "Update complete! gwnum is now at $NEW_VERSION"
