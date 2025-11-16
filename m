From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] privatebin: always update to latest release
Date: Sun, 16 Nov 2025 14:58:25 +0000
Message-ID: <462261.patch.755a942d29b7@nixpkgs.nixlore.dev>
In-Reply-To: <462261@nixpkgs.nixlore.dev>
References: <462261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462261/commits/755a942d29b7bc01458106c52112c90314e37734
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/privatebin/package.nix | 3 +--
 pkgs/by-name/pr/privatebin/update.sh   | 5 +++++
 2 files changed, 6 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/pr/privatebin/update.sh

diff --git a/pkgs/by-name/pr/privatebin/package.nix b/pkgs/by-name/pr/privatebin/package.nix
index 12f1cd29c0f3..942d2d42e7e3 100644
--- a/pkgs/by-name/pr/privatebin/package.nix
+++ b/pkgs/by-name/pr/privatebin/package.nix
@@ -3,7 +3,6 @@
   stdenvNoCC,
   fetchFromGitHub,
   nixosTests,
-  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -26,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = nixosTests.privatebin;
-    updateScript = nix-update-script { };
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/pr/privatebin/update.sh b/pkgs/by-name/pr/privatebin/update.sh
new file mode 100755
index 000000000000..426dbcf5a919
--- /dev/null
+++ b/pkgs/by-name/pr/privatebin/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+version=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sfL "https://api.github.com/repos/PrivateBin/PrivateBin/releases/latest" | jq -r .tag_name)
+nix-update --version="$version" privatebin
