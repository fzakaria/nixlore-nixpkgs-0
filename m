From: "brubsby" <brubsbybrubsby@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pfgw: 4.1.5-unstable-2025-11-17 -> 4.1.7-unstable-2026-01-05
Date: Sat, 20 Dec 2025 02:33:50 +0000
Message-ID: <472590.patch.280eb44b7ecf@nixpkgs.nixlore.dev>
In-Reply-To: <472590@nixpkgs.nixlore.dev>
References: <472590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472590/commits/280eb44b7ecf20d73f84b9e62458321ea8e710ac
X-GitHub-Login: brubsby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pfgw/package.nix | 10 +++++-----
 pkgs/by-name/pf/pfgw/update.sh   |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pf/pfgw/package.nix b/pkgs/by-name/pf/pfgw/package.nix
index 2e6bb1a08afd..d510d8c4ed11 100644
--- a/pkgs/by-name/pf/pfgw/package.nix
+++ b/pkgs/by-name/pf/pfgw/package.nix
@@ -9,18 +9,18 @@
 
 let
   gwnum-pinned = gwnum.override {
-    version = "31.01b02";
-    hash = "sha256-TttiqcMY/8+Vf4SF31B2/sMrRmUzfLR6Xu26Y5McEfM=";
+    version = "31.04b02";
+    hash = "sha256-9raQlbY7CRybXQA/GBUK4Pat6mlzUV8+o9m7ErP/Tr0=";
   };
 in
 stdenv.mkDerivation {
   pname = "pfgw";
-  version = "4.1.5-unstable-2025-11-17";
+  version = "4.1.7-unstable-2026-01-05";
 
   src = fetchsvn {
     url = "https://svn.code.sf.net/p/openpfgw/code/";
-    rev = "709";
-    hash = "sha256-FPZ2kz1Pc3tTeRxHj6ETHfHsjmEehVM/lYzqXd+UKF8=";
+    rev = "711";
+    hash = "sha256-0AQuBT1Vll3TOrTWCTCHqt15lynXLtUcpnZA7aAT4jA=";
   };
 
   buildInputs = [
diff --git a/pkgs/by-name/pf/pfgw/update.sh b/pkgs/by-name/pf/pfgw/update.sh
index 42696e491d64..a9f467c47668 100755
--- a/pkgs/by-name/pf/pfgw/update.sh
+++ b/pkgs/by-name/pf/pfgw/update.sh
@@ -69,14 +69,14 @@ GWNUM_MINOR_PADDED=$(printf "%02d" "${GWNUM_MINOR#0}")
 
 echo "pfgw expects gwnum: $GWNUM_MAJOR.$GWNUM_MINOR"
 
-BASE_URL="https://download.mersenne.ca/gimps/v$GWNUM_MAJOR/$GWNUM_MAJOR.$GWNUM_MINOR/"
+BASE_URL="https://download.mersenne.ca/gimps/v$GWNUM_MAJOR/$GWNUM_MAJOR.$GWNUM_MINOR_PADDED/"
 if ! curl --output /dev/null --silent --head --fail "$BASE_URL"; then
-    BASE_URL="https://download.mersenne.ca/gimps/v$GWNUM_MAJOR/_pre-release/"
+    BASE_URL="https://download.mersenne.ca/gimps/v$GWNUM_MAJOR/_pre-release/$GWNUM_MAJOR.$GWNUM_MINOR_PADDED/"
 fi
 
 echo "Scanning $BASE_URL..."
 LATEST_PATCH=$(curl -s "$BASE_URL" | \
-    grep -oP "p95v${GWNUM_MAJOR}${GWNUM_MINOR_PADDED}b\K[0-9]+" | \
+    grep -oP "p95v${GWNUM_MAJOR}${GWNUM_MINOR_PADDED}b\K[0-9]+(?=\.source\.zip)" | \
     sort -rn | head -n 1)
 
 if [[ -z "$LATEST_PATCH" ]]; then
