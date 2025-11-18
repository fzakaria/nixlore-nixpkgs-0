From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] antigravity: simplify update.sh
Date: Tue, 18 Nov 2025 18:19:10 +0000
Message-ID: <462960.patch.e9f0688b449d@nixpkgs.nixlore.dev>
In-Reply-To: <462960@nixpkgs.nixlore.dev>
References: <462960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462960/commits/e9f0688b449dc77479548ae34e9ba8f6aa14e943
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity/update.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/antigravity/update.sh b/pkgs/by-name/an/antigravity/update.sh
index e352437fa1de..c7cb5b886f38 100755
--- a/pkgs/by-name/an/antigravity/update.sh
+++ b/pkgs/by-name/an/antigravity/update.sh
@@ -10,14 +10,14 @@ SOURCES_JSON="${SCRIPT_DIR}/sources.json"
 
 echo "Fetching latest release information..."
 page=$(curl -fsSL --compressed "https://antigravity.google/download/linux")
-script_name=$(printf '%s\n' "$page" | grep -o 'main-[a-zA-Z0-9]*\.js' | head -n 1)
+script_name=$(printf '%s\n' "$page" | grep -o 'main-[a-zA-Z0-9]*\.js' | head -n1)
 js_content=$(curl -fsSL --compressed "https://antigravity.google/$script_name")
 
 # Extract Linux x86_64 URL
 linux_x86_64_url=$(
   printf '%s\n' "$js_content" \
     | grep -o 'https://[^"]*/linux-x64/Antigravity.tar.gz' \
-    | head -n 1
+    | head -n1
 )
 
 # Extract version and check for update
@@ -27,7 +27,7 @@ version=$(
 )
 echo "Version: $version"
 
-current_version=$(sed -n 's/.*version = "\(.*\)".*/\1/p' "$PACKAGE_NIX" | head -n1)
+current_version=$(grep -oP '^\s*version = "\K[^"]+' "$PACKAGE_NIX" | head -n1)
 if [[ "$version" == "$current_version" ]]; then
   echo "Antigravity is already up-to-date"
   exit 0
@@ -40,8 +40,8 @@ darwin_aarch64_url="${linux_x86_64_url/linux-x64\/Antigravity.tar.gz/darwin-arm\
 
 echo "Prefetching x86_64-linux from $linux_x86_64_url..."
 prefetch_output=$(nix-prefetch-url --print-path "$linux_x86_64_url")
-linux_x86_64_hash_base32=$(echo "$prefetch_output" | head -n 1)
-archive_path=$(echo "$prefetch_output" | tail -n 1)
+linux_x86_64_hash_base32=$(echo "$prefetch_output" | head -n1)
+archive_path=$(echo "$prefetch_output" | tail -n1)
 echo "path is '$archive_path'" >&2
 linux_x86_64_hash=$(nix-hash --type sha256 --to-sri "$linux_x86_64_hash_base32")
 
