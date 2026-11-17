From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb3: fix build with system libraries
Date: Tue, 17 Nov 2026 08:31:13 +0000
Message-ID: <589390.patch.fd69751a7c68@nixpkgs.nixlore.dev>
In-Reply-To: <589390@nixpkgs.nixlore.dev>
References: <589390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589390/commits/fd69751a7c6831b268edd3db7190b9ba60f302fe
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/in/influxdb3/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/in/influxdb3/package.nix b/pkgs/by-name/in/influxdb3/package.nix
index ffa6d4a932cf..ff0a6cc1d444 100644
--- a/pkgs/by-name/in/influxdb3/package.nix
+++ b/pkgs/by-name/in/influxdb3/package.nix
@@ -2,10 +2,13 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
   protobuf,
   python3,
   rust-jemalloc-sys-unprefixed,
   rustc,
+  sqlite,
+  zstd,
   makeWrapper,
   nix-update-script,
 }:
@@ -23,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
+    pkg-config
     protobuf
     rustc.llvmPackages.lld
   ];
@@ -30,6 +34,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     rust-jemalloc-sys-unprefixed
     python3
+    sqlite
+    zstd
   ];
 
   env = {
