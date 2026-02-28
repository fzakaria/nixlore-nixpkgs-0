From: "Kermina Awad" <kerminaawad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ente-web: create update script
Date: Sat, 28 Feb 2026 06:55:04 +0000
Message-ID: <495113.patch.8e20a55ca6d8@nixpkgs.nixlore.dev>
In-Reply-To: <495113@nixpkgs.nixlore.dev>
References: <495113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495113/commits/8e20a55ca6d8c222a641e02e8b16ebdb79d283ff
X-GitHub-Login: nicegamer7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-web/package.nix | 59 ++++++++++++++++++++++++----
 1 file changed, 52 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
index cab58f83e42b..fb95fc65ca92 100644
--- a/pkgs/by-name/en/ente-web/package.nix
+++ b/pkgs/by-name/en/ente-web/package.nix
@@ -12,7 +12,7 @@
   wasm-pack,
   yarnConfigHook,
   yarnBuildHook,
-  nix-update-script,
+  writeScript,
   extraBuildEnv ? { },
   # This package contains serveral sub-applications. This specifies which of them you want to build.
   enteApp ? "photos",
@@ -106,12 +106,57 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstall
     '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "photos-v(.*)"
-    ];
-  };
+  passthru.updateScript = writeScript "update-ente-web" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p coreutils nix-update gnugrep gnused curl
+
+    set -eu -o pipefail
+
+    # Assume the current working directory is Nixpkgs
+    file_path="./pkgs/by-name/en/ente-web/package.nix"
+
+    # Extract version, then update
+    old_version=$(grep -oP 'version = "\K[^"]+' "$file_path" | head -n1)
+    if [[ -z "$old_version" ]]; then
+      echo "Failed to extract old version from $file_path"
+      exit 1
+    fi
+
+    nix-update ente-web --version-regex 'photos-v(.*)'
+
+    new_version=$(grep -oP 'version = "\K[^"]+' "$file_path" | head -n1)
+    if [[ -z "$new_version" ]]; then
+      echo "Failed to extract new version from $file_path"
+      exit 1
+    fi
+
+    if [[ "$old_version" == "$new_version" ]]; then
+      echo "No update"
+      exit 0
+    fi
+
+    echo "Updated to version $new_version, checking wasm-bindgen..."
+
+    # Fetch Cargo.lock from GitHub instead of cloning repository
+    cargo_lock_url="https://raw.githubusercontent.com/ente-io/ente/photos-v$new_version/web/packages/wasm/Cargo.lock"
+
+    wasm_bindgen_version=$(curl -s "$cargo_lock_url" | tr -d '\r' | grep -A1 '^name = "wasm-bindgen"$' | grep -oP 'version = "\K[^"]+' | head -n1)
+
+    if [[ -z "$wasm_bindgen_version" ]]; then
+      echo "Failed to find wasm-bindgen version in Cargo.lock from $cargo_lock_url"
+      exit 1
+    fi
+
+    echo "Found wasm-bindgen version: $wasm_bindgen_version"
+
+    # Construct new attribute name
+    wasm_bindgen_attr="wasm-bindgen-cli_''${wasm_bindgen_version//./_}"
+
+    # Replace old attribute name in file
+    sed -i "s/wasm-bindgen-cli_[0-9_]\+/$wasm_bindgen_attr/g" "$file_path"
+
+    echo "Successfully updated wasm-bindgen-cli to $wasm_bindgen_attr"
+  '';
 
   meta = {
     description = "Ente application web frontends";
