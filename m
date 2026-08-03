From: "Ivan Berlin" <me@godmod.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jigasi: 1.1-395-g3bb4143 -> 1.1-412-ge9a3acc
Date: Mon, 03 Aug 2026 02:56:43 +0000
Message-ID: <548654.patch.1f4079a25539@nixpkgs.nixlore.dev>
In-Reply-To: <548654@nixpkgs.nixlore.dev>
References: <548654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548654/commits/1f4079a25539c204cb0d406dbf8ae4b5d68fe5cc
X-GitHub-Login: g0dm0d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jigasi/package.nix |  6 ++++--
 pkgs/by-name/ji/jigasi/update.sh   | 12 ++++++++++++
 2 files changed, 16 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/by-name/ji/jigasi/update.sh

diff --git a/pkgs/by-name/ji/jigasi/package.nix b/pkgs/by-name/ji/jigasi/package.nix
index 7854593db080..ce34c4a6bd66 100644
--- a/pkgs/by-name/ji/jigasi/package.nix
+++ b/pkgs/by-name/ji/jigasi/package.nix
@@ -9,10 +9,10 @@
 
 let
   pname = "jigasi";
-  version = "1.1-395-g3bb4143";
+  version = "1.1-412-ge9a3acc";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jigasi_${version}-1_all.deb";
-    hash = "sha256-kBUo9TZZs3/OUrV1t813jk8Pf2vNrKEP7hZL2L2oMNE=";
+    hash = "sha256-NlJxfUyUGUqyk8rQAtykZhyAhMapmTvca42HaG1MRJU=";
   };
 in
 stdenv.mkDerivation {
@@ -38,6 +38,8 @@ stdenv.mkDerivation {
     single-node-smoke-test = nixosTests.jitsi-meet;
   };
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Server-side application that allows regular SIP clients to join Jitsi Meet conferences";
     mainProgram = "jigasi";
diff --git a/pkgs/by-name/ji/jigasi/update.sh b/pkgs/by-name/ji/jigasi/update.sh
new file mode 100755
index 000000000000..48aca92606a9
--- /dev/null
+++ b/pkgs/by-name/ji/jigasi/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl pup common-updater-scripts
+
+set -eu -o pipefail
+
+version="$(curl https://download.jitsi.org/stable/ | \
+    pup 'a[href] text{}' | \
+    awk -F'[_-]' '/jigasi_/ {printf $2"-"$3"-"$4"\n"}' | \
+    sort -Vu | \
+    tail -n 1)"
+
+update-source-version jigasi "$version"
