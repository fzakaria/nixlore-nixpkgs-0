From: "Julia Mertz" <info@juliamertz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aptakube: Add passthru.updateScript
Date: Mon, 25 Aug 2025 22:06:09 +0000
Message-ID: <436915.patch.b63a4ef813b6@nixpkgs.nixlore.dev>
In-Reply-To: <436915@nixpkgs.nixlore.dev>
References: <436915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436915/commits/b63a4ef813b657bb178ffba01af5c7c8f13f2209
X-GitHub-Login: juliamertz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aptakube/darwin.nix  |  2 ++
 pkgs/by-name/ap/aptakube/linux.nix   |  2 ++
 pkgs/by-name/ap/aptakube/package.nix |  5 +++++
 pkgs/by-name/ap/aptakube/update.sh   | 18 ++++++++++++++++++
 4 files changed, 27 insertions(+)
 create mode 100755 pkgs/by-name/ap/aptakube/update.sh

diff --git a/pkgs/by-name/ap/aptakube/darwin.nix b/pkgs/by-name/ap/aptakube/darwin.nix
index a01e8798cddc..1d221c064bd9 100644
--- a/pkgs/by-name/ap/aptakube/darwin.nix
+++ b/pkgs/by-name/ap/aptakube/darwin.nix
@@ -5,12 +5,14 @@
 
   pname,
   version,
+  passthru,
   meta,
 }:
 stdenvNoCC.mkDerivation {
   inherit
     pname
     version
+    passthru
     meta
     ;
 
diff --git a/pkgs/by-name/ap/aptakube/linux.nix b/pkgs/by-name/ap/aptakube/linux.nix
index ce14bce74e35..60213cf3ec1b 100644
--- a/pkgs/by-name/ap/aptakube/linux.nix
+++ b/pkgs/by-name/ap/aptakube/linux.nix
@@ -7,12 +7,14 @@
 
   pname,
   version,
+  passthru,
   meta,
 }:
 stdenvNoCC.mkDerivation {
   inherit
     pname
     version
+    passthru
     meta
     ;
 
diff --git a/pkgs/by-name/ap/aptakube/package.nix b/pkgs/by-name/ap/aptakube/package.nix
index 2ff007fed528..ff282feed8ce 100644
--- a/pkgs/by-name/ap/aptakube/package.nix
+++ b/pkgs/by-name/ap/aptakube/package.nix
@@ -7,6 +7,9 @@
 let
   pname = "aptakube";
   version = "1.11.10";
+  passthru = {
+    updateScript = ./update.sh;
+  };
   meta = {
     homepage = "https://aptakube.com/";
     description = "Modern, lightweight and multi-cluster Kubernetes GUI";
@@ -21,6 +24,7 @@ if stdenv.hostPlatform.isDarwin then
     inherit
       pname
       version
+      passthru
       meta
       ;
   }
@@ -29,6 +33,7 @@ else
     inherit
       pname
       version
+      passthru
       meta
       ;
   }
diff --git a/pkgs/by-name/ap/aptakube/update.sh b/pkgs/by-name/ap/aptakube/update.sh
new file mode 100755
index 000000000000..83c7ff9a0d1a
--- /dev/null
+++ b/pkgs/by-name/ap/aptakube/update.sh
@@ -0,0 +1,18 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gawk gnused jq
+
+set -euo pipefail
+
+version="$(curl --silent "https://api.github.com/repos/aptakube/aptakube/tags" | jq '.[0].name' --raw-output)"
+checksums="$(curl -L --silent "https://github.com/aptakube/aptakube/releases/download/$version/checksums.txt")"
+
+get_hash() {
+  echo "$checksums" | awk "/$1/ {print \$1}" | xargs nix-hash --type sha256 --to-sri
+}
+
+linux_hash=$(get_hash "aptakube_${version}_amd64.deb")
+darwin_hash=$(get_hash "Aptakube_${version}_universal.dmg")
+
+sed -i "s|version = \"[0-9.]*\"|version = \"${version}\"|" pkgs/by-name/ap/aptakube/package.nix
+sed -i "s|sha256 = \".*\"|sha256 = \"${linux_hash}\"|" pkgs/by-name/ap/aptakube/linux.nix
+sed -i "s|sha256 = \".*\"|sha256 = \"${darwin_hash}\"|" pkgs/by-name/ap/aptakube/darwin.nix
