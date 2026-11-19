From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] junixsocket-common: add updateScript
Date: Thu, 19 Nov 2026 13:07:20 +0000
Message-ID: <590461.patch.2c29fae5e670@nixpkgs.nixlore.dev>
In-Reply-To: <590461@nixpkgs.nixlore.dev>
References: <590461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590461/commits/2c29fae5e670c10436f9c8035b82f27683afd2fb
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../by-name/ju/junixsocket-common/package.nix |  2 ++
 pkgs/by-name/ju/junixsocket-common/update.sh  | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100755 pkgs/by-name/ju/junixsocket-common/update.sh

diff --git a/pkgs/by-name/ju/junixsocket-common/package.nix b/pkgs/by-name/ju/junixsocket-common/package.nix
index 5ff5893386b6..048b1c940e45 100644
--- a/pkgs/by-name/ju/junixsocket-common/package.nix
+++ b/pkgs/by-name/ju/junixsocket-common/package.nix
@@ -8,6 +8,8 @@ fetchMavenArtifact {
   artifactId = "junixsocket-common";
   version = "2.10.1";
   hash = "sha256-GeX3YVrSKT81Mrw/mRsxOWwRYYNOidmmqgx975OcZyk=";
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://kohlschutter.github.io/junixsocket/";
     description = "Java/JNI library that allows the use of Unix Domain Sockets (AF_UNIX sockets) and other socket types, such as AF_TIPC and AF_VSOCK, from Java, using the standard Socket API";
diff --git a/pkgs/by-name/ju/junixsocket-common/update.sh b/pkgs/by-name/ju/junixsocket-common/update.sh
new file mode 100755
index 000000000000..faafbbb776f0
--- /dev/null
+++ b/pkgs/by-name/ju/junixsocket-common/update.sh
@@ -0,0 +1,22 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep gnused common-updater-scripts
+# shellcheck shell=bash
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")/../../../.."
+
+version=$(
+    curl --fail --silent https://repo1.maven.org/maven2/com/kohlschutter/junixsocket/junixsocket-common/maven-metadata.xml |
+        grep -oP '<release>\K[^<]+'
+)
+update-source-version junixsocket-common "$version" --source-key=jar
+
+for attr in junixsocket-native-common junixsocket-mysql; do
+    file=$(nix-instantiate --eval --raw -A "$attr.meta.position")
+    file=${file%:*}
+    old_hash=$(nix-instantiate --eval --raw -A "$attr.jar.outputHash")
+    url=$(nix-instantiate --eval --raw -E "builtins.head (import ./. { }).$attr.jar.urls")
+    new_hash=$(nix-hash --type sha256 --to-sri "$(nix-prefetch-url --type sha256 "$url")")
+    sed -i "s|\"$old_hash\"|\"$new_hash\"|" "$file"
+done
