From: "Mr.Banana Egg" <183596302+Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitkraken: add aarch64-linux support
Date: Wed, 09 Dec 2026 06:04:49 +0000
Message-ID: <599704.patch.c8237ad6a737@nixpkgs.nixlore.dev>
In-Reply-To: <599704@nixpkgs.nixlore.dev>
References: <599704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599704/commits/c8237ad6a73750af44f53f3415d1adf9a8835052
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 16 +++++++++++++---
 pkgs/by-name/gi/gitkraken/update.sh   |  1 +
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 1c3eb5b898c6..abdbe5e882d2 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -66,6 +66,11 @@ let
       hash = "sha256-6KCgoCq95IhK6xA0WQ13+0sYgdxbq4UCECvtJgGgbrQ=";
     };
 
+    aarch64-linux = fetchzip {
+      url = "https://api.gitkraken.dev/releases/production/linux/arm64/${version}/gitkraken-aarch64.tar.gz";
+      hash = "sha256-DJgUUNWmj3UsV+UFkCowV0YTlszS8tCs/l3+pNyeXn0=";
+    };
+
     aarch64-darwin = fetchzip {
       url = "https://api.gitkraken.dev/releases/production/darwin/arm64/${version}/GitKraken-v${version}.zip";
       hash = "sha256-UlbbaNBD9DYhCNheadg4mGcWtcrwBp9VIsAMuP86HzQ=";
@@ -203,9 +208,14 @@ let
 
       # SSL and permissions fix for bundled nodegit
       pushd $out/share/${pname}/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release
-      mv nodegit-x64-ubuntu-20.node nodegit-x64-ubuntu-20-ssl-1.1.1.node
-      mv nodegit-x64-ubuntu-20-ssl-static.node nodegit-x64-ubuntu-20.node
-      chmod 755 nodegit-x64-ubuntu-20.node
+      if [ -d nodegit-x64-ubuntu-20.node ]; then
+        arch="x64"
+      else
+        arch="arm64"
+      fi
+      mv nodegit-$arch-ubuntu-20.node nodegit-$arch-ubuntu-20-ssl-1.1.1.node
+      mv nodegit-$arch-ubuntu-20-ssl-static.node nodegit-$arch-ubuntu-20.node
+      chmod 755 nodegit-$arch-ubuntu-20.node
       popd
 
       # Devendor bundled git
diff --git a/pkgs/by-name/gi/gitkraken/update.sh b/pkgs/by-name/gi/gitkraken/update.sh
index 3330868113c0..d0dd2b1ac3b2 100755
--- a/pkgs/by-name/gi/gitkraken/update.sh
+++ b/pkgs/by-name/gi/gitkraken/update.sh
@@ -14,6 +14,7 @@ version=$(curl -fsSL https://api.gitkraken.dev/releases/production/linux/x64/REL
 # Hardcoded URLs to compute hashes
 declare -A tarballs=(
   ["x86_64-linux"]="https://api.gitkraken.dev/releases/production/linux/x64/${version}/gitkraken-amd64.tar.gz"
+  ["aarch64-darwin"]="https://api.gitkraken.dev/releases/production/linux/arm64/${version}/gitkraken-aarch64.tar.gz"
   ["aarch64-darwin"]="https://api.gitkraken.dev/releases/production/darwin/arm64/${version}/GitKraken-v${version}.zip"
 )
 
