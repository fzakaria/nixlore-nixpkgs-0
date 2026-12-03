From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: Support for PQ TLS
Date: Thu, 03 Dec 2026 10:02:53 +0000
Message-ID: <597009.patch.7f852658696c@nixpkgs.nixlore.dev>
In-Reply-To: <597009@nixpkgs.nixlore.dev>
References: <597009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597009/commits/7f852658696cc7d75100491607e8f5738373c907
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit backports squidowl/halloy!2623 to the 2026.10 release,
adding support for X25519MLKEM768 group offered by aws-lc.

Given the recent advisory, I think it is preferable to get this patch
it, as Halloy is currently unable to utilize PQ TLS.
---
 pkgs/by-name/ha/halloy/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index dbea6f7c9543..ca7ba72d82d0 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   copyDesktopItems,
   makeDesktopItem,
   libxkbcommon,
@@ -19,6 +20,7 @@
   libxcb,
   alsa-lib,
   zstd,
+  aws-lc,
 
   # Halloy comes with native support for a Tor proxy using Arti
   # https://halloy.chat/configuration/proxy#tor
@@ -36,7 +38,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-DgyS7uoLxXoH7NkcEohW9xbuWnm6VBbjIODBW3IGSUA=";
   };
 
-  cargoHash = "sha256-S/6JHaAbT6aylj9qx40YEiMpN7Am8RFy2EpoYkbaWl4=";
+  cargoHash = "sha256-5MOITLClNJZv1q9LyjBoljWTebc8EYEbLjEGdvcPSe4=";
+  cargoPatches = [
+    (fetchpatch {
+      url = "https://github.com/cvengler/halloy/commit/5a09e58f0dfe86eeb89e4d08ab18dd0c0b15b073.patch";
+      hash = "sha256-dRkesvz3dxS5ePJbFU9ihT3Q66N0BeNf5Vy97GytJ2M=";
+    })
+  ];
 
   buildFeatures = lib.optional withTor "tor";
 
@@ -49,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     sqlite
+    aws-lc
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
