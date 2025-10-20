From: "jiriks74" <jiri@stefka.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alvr: Add `android-tools` needed for wired mode
Date: Mon, 20 Oct 2025 14:00:03 +0000
Message-ID: <453873.patch.92f55700a7ae@nixpkgs.nixlore.dev>
In-Reply-To: <453873@nixpkgs.nixlore.dev>
References: <453873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453873/commits/92f55700a7aec26afdcadc42aef651b31b12cf99
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `read-only filesystem` error when ALVR tries to download `adb` itself.
---
 pkgs/by-name/al/alvr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index 23edd3c561bd..9e9427c35426 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   autoAddDriverRunpath,
   alsa-lib,
+  android-tools,
   brotli,
   bzip2,
   celt,
@@ -91,6 +92,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     alsa-lib
+    android-tools
     brotli
     bzip2
     celt
