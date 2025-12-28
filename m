From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notesnook: add update script
Date: Sun, 28 Dec 2025 18:22:42 +0000
Message-ID: <474857.patch.c4918c3cdb46@nixpkgs.nixlore.dev>
In-Reply-To: <474857@nixpkgs.nixlore.dev>
References: <474857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474857/commits/c4918c3cdb4677f56b42ea216ee9a47eb320e7cb
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notesnook/hashes.nix  |  6 ++++++
 pkgs/by-name/no/notesnook/package.nix | 15 +++++++--------
 pkgs/by-name/no/notesnook/update.sh   | 25 +++++++++++++++++++++++++
 3 files changed, 38 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/no/notesnook/hashes.nix
 create mode 100755 pkgs/by-name/no/notesnook/update.sh

diff --git a/pkgs/by-name/no/notesnook/hashes.nix b/pkgs/by-name/no/notesnook/hashes.nix
new file mode 100644
index 000000000000..2b8c38fb0152
--- /dev/null
+++ b/pkgs/by-name/no/notesnook/hashes.nix
@@ -0,0 +1,6 @@
+{
+  x86_64-linux = "sha256-jvQph74dMQgino3K1ZFLT/fsJVdTHVqMQaW0RQhfci0=";
+  aarch64-linux = "sha256-jrKmZmdx1T1wrlM0y195Z2MsI1XpFn0gyFyf7N/aUzo=";
+  x86_64-darwin = "sha256-bJ+sq6/lZcLcM7R2KAigemdpRDqSiExfcSunNQ7cGw0=";
+  aarch64-darwin = "sha256-DTY0gq62aXOanZvYletyXl5xmcs30vWTKE4nZujRCq0=";
+}
diff --git a/pkgs/by-name/no/notesnook/package.nix b/pkgs/by-name/no/notesnook/package.nix
index 582e567759bf..5e22b1b3d0ad 100644
--- a/pkgs/by-name/no/notesnook/package.nix
+++ b/pkgs/by-name/no/notesnook/package.nix
@@ -25,20 +25,17 @@ let
 
   src = fetchurl {
     url = "https://github.com/streetwriters/notesnook/releases/download/v${version}/notesnook_${suffix}";
-    hash =
-      {
-        x86_64-linux = "sha256-jvQph74dMQgino3K1ZFLT/fsJVdTHVqMQaW0RQhfci0=";
-        aarch64-linux = "sha256-jrKmZmdx1T1wrlM0y195Z2MsI1XpFn0gyFyf7N/aUzo=";
-        x86_64-darwin = "sha256-bJ+sq6/lZcLcM7R2KAigemdpRDqSiExfcSunNQ7cGw0=";
-        aarch64-darwin = "sha256-DTY0gq62aXOanZvYletyXl5xmcs30vWTKE4nZujRCq0=";
-      }
-      .${system} or throwSystem;
+    hash = (import ./hashes.nix).${system} or throwSystem;
   };
 
   appimageContents = appimageTools.extractType2 {
     inherit pname version src;
   };
 
+  passthru = {
+    updateScript = ./update.sh;
+  };
+
   meta = {
     description = "Fully open source & end-to-end encrypted note taking alternative to Evernote";
     longDescription = ''
@@ -67,6 +64,7 @@ let
       version
       src
       meta
+      passthru
       ;
 
     nativeBuildInputs = [ makeWrapper ];
@@ -91,6 +89,7 @@ let
       version
       src
       meta
+      passthru
       ;
 
     nativeBuildInputs = [ _7zz ];
diff --git a/pkgs/by-name/no/notesnook/update.sh b/pkgs/by-name/no/notesnook/update.sh
new file mode 100755
index 000000000000..5241fe33557b
--- /dev/null
+++ b/pkgs/by-name/no/notesnook/update.sh
@@ -0,0 +1,25 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl jq
+
+set -xe
+
+fetch() {
+  platform=$1
+  suffix=$2
+  hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "https://github.com/streetwriters/notesnook/releases/download/v$latestVersion/notesnook_$suffix")")
+  printf '  %s = "%s";\n' "$platform" "$hash" >> "$dirname/hashes.nix"
+}
+
+dirname="$(dirname "$0")"
+
+latestTag=$(curl ${GITHUB_TOKEN:+-u":$GITHUB_TOKEN"} https://api.github.com/repos/streetwriters/notesnook/releases/latest | jq -r ".tag_name")
+latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
+
+sed -i "s/version = \"$UPDATE_NIX_OLD_VERSION\";/version = \"$latestVersion\";/" "$dirname/package.nix"
+
+printf '{\n' > "$dirname/hashes.nix"
+fetch x86_64-linux linux_x86_64.AppImage
+fetch aarch64-linux linux_arm64.AppImage
+fetch x86_64-darwin mac_x64.dmg
+fetch aarch64-darwin mac_arm64.dmg
+printf '}\n' >> "$dirname/hashes.nix"
