From: "Jack Kelly" <jack.kelly@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdkafka: Add cyrus_sasl dependency and pkg-config to find it
Date: Tue, 15 Jul 2025 07:08:33 +0000
Message-ID: <425308.patch.0884239e6ea0@nixpkgs.nixlore.dev>
In-Reply-To: <425308@nixpkgs.nixlore.dev>
References: <425308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425308/commits/0884239e6ea0970739b2193d37db77d282f9d19d
X-GitHub-Login: JackKelly-Bellroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rdkafka's CMake-based build system will silently disable this support
if it cannot find this library, or if it can't use pkg-config to
search for it.

Fixes #425304
---
 pkgs/by-name/rd/rdkafka/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/rd/rdkafka/package.nix b/pkgs/by-name/rd/rdkafka/package.nix
index 396f64e2f4a9..3cfa35ac3165 100644
--- a/pkgs/by-name/rd/rdkafka/package.nix
+++ b/pkgs/by-name/rd/rdkafka/package.nix
@@ -5,9 +5,11 @@
   zlib,
   zstd,
   openssl,
+  cyrus_sasl,
   curl,
   cmake,
   ninja,
+  pkg-config,
   deterministic-host-uname,
 }:
 
@@ -30,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
+    pkg-config
     # cross: build system uses uname to determine host system
     deterministic-host-uname
   ];
@@ -38,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     zstd
     openssl
+    cyrus_sasl
     curl
   ];
 
