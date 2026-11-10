From: "Devin Smith" <devinsmith@deephaven.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confluent-platform: 7.7.0 -> 8.4.1
Date: Tue, 10 Nov 2026 20:15:36 +0000
Message-ID: <586360.patch.91a0bc89b8ba@nixpkgs.nixlore.dev>
In-Reply-To: <586360@nixpkgs.nixlore.dev>
References: <586360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586360/commits/91a0bc89b8ba2cf8182b5b8c58471a5971db3e4c
X-GitHub-Login: devinrsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also switch deprecated substituteInPlace --replace to --replace-fail.
---
 pkgs/by-name/co/confluent-platform/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/confluent-platform/package.nix b/pkgs/by-name/co/confluent-platform/package.nix
index 05f1395ceda5..dbea93f2fe8f 100644
--- a/pkgs/by-name/co/confluent-platform/package.nix
+++ b/pkgs/by-name/co/confluent-platform/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "confluent-platform";
-  version = "7.7.0";
+  version = "8.4.1";
 
   src = fetchurl {
     url = "https://packages.confluent.io/archive/${lib.versions.majorMinor finalAttrs.version}/confluent-${finalAttrs.version}.tar.gz";
-    hash = "sha256-w5dazjSZTv/zqNcOcmyUUu8z5wftsJtBeU3bO1WhQ6k=";
+    hash = "sha256-hDR4i0H8+0kQnd1VOku5KhDpS7Ay78MqYihCTi/FP7w=";
   };
 
   nativeBuildInputs = [
@@ -37,10 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     # allow us the specify logging directory using env
     substituteInPlace $out/bin/kafka-run-class \
-      --replace 'LOG_DIR="$base_dir/logs"' 'LOG_DIR="$KAFKA_LOG_DIR"'
+      --replace-fail 'LOG_DIR="$base_dir/logs"' 'LOG_DIR="$KAFKA_LOG_DIR"'
 
     substituteInPlace $out/bin/ksql-run-class \
-      --replace 'LOG_DIR="$base_dir/logs"' 'LOG_DIR="$KAFKA_LOG_DIR"'
+      --replace-fail 'LOG_DIR="$base_dir/logs"' 'LOG_DIR="$KAFKA_LOG_DIR"'
 
     for p in $out/bin\/*; do
       wrapProgram $p \
