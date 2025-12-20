From: "brubsby" <brubsbybrubsby@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gwnum: 31.01b02 -> 31.04b02
Date: Sat, 20 Dec 2025 02:33:49 +0000
Message-ID: <472590.patch.05012490713d@nixpkgs.nixlore.dev>
In-Reply-To: <472590@nixpkgs.nixlore.dev>
References: <472590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472590/commits/05012490713d63daaa804cd12fee2a71798a92d0
X-GitHub-Login: brubsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwnum/package.nix | 12 ++++--------
 pkgs/by-name/gw/gwnum/update.sh   | 14 ++++++++++++++
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gw/gwnum/package.nix b/pkgs/by-name/gw/gwnum/package.nix
index e0eee47a0b65..d06f6a3a67f2 100644
--- a/pkgs/by-name/gw/gwnum/package.nix
+++ b/pkgs/by-name/gw/gwnum/package.nix
@@ -4,8 +4,8 @@
   fetchurl,
   unzip,
   gmp,
-  version ? "31.01b02",
-  hash ? "sha256-TttiqcMY/8+Vf4SF31B2/sMrRmUzfLR6Xu26Y5McEfM=",
+  version ? "31.04b02",
+  hash ? "sha256-9raQlbY7CRybXQA/GBUK4Pat6mlzUV8+o9m7ErP/Tr0=",
 }:
 
 let
@@ -17,10 +17,6 @@ let
       throw "Invalid version format: ${version}";
   rawMinor = lib.elemAt versionMatch 1;
   rawPatch = lib.elemAt versionMatch 2;
-
-  minor = toString (lib.toIntBase10 rawMinor);
-  paddedMinor = lib.fixedWidthString 2 "0" minor;
-  patch = lib.fixedWidthString 2 "0" rawPatch;
 in
 stdenv.mkDerivation {
   pname = "gwnum";
@@ -28,8 +24,8 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     urls = [
-      "https://download.mersenne.ca/gimps/v${major}/${major}.${minor}/p95v${major}${paddedMinor}b${patch}.source.zip"
-      "https://download.mersenne.ca/gimps/v${major}/_pre-release/p95v${major}${paddedMinor}b${patch}.source.zip"
+      "https://download.mersenne.ca/gimps/v${major}/${major}.${rawMinor}/p95v${major}${rawMinor}b${rawPatch}.source.zip"
+      "https://download.mersenne.ca/gimps/v${major}/_pre-release/${major}.${rawMinor}/p95v${major}${rawMinor}b${rawPatch}.source.zip"
     ];
     inherit hash;
   };
diff --git a/pkgs/by-name/gw/gwnum/update.sh b/pkgs/by-name/gw/gwnum/update.sh
index e0064acf05a1..f982ddb5cad0 100755
--- a/pkgs/by-name/gw/gwnum/update.sh
+++ b/pkgs/by-name/gw/gwnum/update.sh
@@ -26,6 +26,20 @@ fi
 
 BASE_URL="https://download.mersenne.ca/gimps/v$LATEST_MAJOR/${LATEST_MINOR_DIR}/"
 
+if [[ "$LATEST_MINOR_DIR" == "_pre-release" ]]; then
+    echo "Checking $BASE_URL for subdirectories..."
+    SUB_DIR=$(curl -s "$BASE_URL" | \
+        grep -oP 'href="/gimps/v[0-9]+/_pre-release/([^"]+)"' | \
+        cut -d'"' -f2 | \
+        rev | cut -d/ -f1 | rev | \
+        grep -vE "parent|http" | \
+        sort -V | \
+        tail -n 1)
+    if [[ -n "$SUB_DIR" ]]; then
+        BASE_URL="${BASE_URL}${SUB_DIR}/"
+    fi
+fi
+
 echo "Checking $BASE_URL for the latest source zip..."
 LATEST_FILE=$(curl -s "$BASE_URL" | grep -oP 'p95v[0-9]+b[0-9]+\.source\.zip' | sort -V | tail -n 1)
 
