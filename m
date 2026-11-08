From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.datadog_trace: fix build with system zstd
Date: Sun, 08 Nov 2026 12:24:08 +0000
Message-ID: <584931.patch.80d02769de4f@nixpkgs.nixlore.dev>
In-Reply-To: <584931@nixpkgs.nixlore.dev>
References: <584931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584931/commits/80d02769de4f1ef8cec2c96b8ff61699e9b71b31
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/datadog_trace/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index be2a685b81f1..79e9e9c54703 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -12,6 +12,8 @@
   pcre2,
   valgrind,
   libiconv,
+  pkg-config,
+  zstd,
 }:
 
 buildPecl rec {
@@ -40,6 +42,7 @@ buildPecl rec {
   nativeBuildInputs = [
     cargo
     cmake
+    pkg-config
     rustc
     rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
@@ -48,6 +51,7 @@ buildPecl rec {
   buildInputs = [
     curl
     pcre2
+    zstd
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     valgrind
