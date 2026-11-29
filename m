From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbw: change source to use new supported fork
Date: Sun, 29 Nov 2026 10:01:26 +0000
Message-ID: <594969.patch.39f72dc93dc5@nixpkgs.nixlore.dev>
In-Reply-To: <594969@nixpkgs.nixlore.dev>
References: <594969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594969/commits/39f72dc93dc5a498f70266aed52ea53031485ce6
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbw/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index 3939bfc34165..bb84d72df1db 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   rustPlatform,
-  fetchzip,
+  fetchFromGitHub,
   openssl,
   pkg-config,
   installShellFiles,
@@ -21,14 +21,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rbw";
-  version = "1.15.0";
+  version = "1.19.0";
 
-  src = fetchzip {
-    url = "https://git.tozt.net/rbw/snapshot/rbw-${finalAttrs.version}.tar.gz";
-    hash = "sha256-N/s1flB+s2HwEeLsf7YlJG+5TJgP8Wu7PHNPWmVfpIo=";
+  src = fetchFromGitHub {
+    owner = "TimotheFCN";
+    repo = "rbw-ng";
+    rev = finalAttrs.version;
+    hash = "sha256-ryGeoBxPrIzU5AUZE1vrhX2kFzoD0EbQRVJsoCjAyhI=";
   };
 
-  cargoHash = "sha256-N4IxnAXDvD+vp3LUB9CKYM+1C5i1Flihk+Pfb2c5IWY=";
+  cargoHash = "sha256-AgIJyAtF8UYhgbsHVuhew7qsdGJngTumx8e9xXZ6EI0=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -72,8 +74,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Unofficial command line client for Bitwarden";
-    homepage = "https://crates.io/crates/rbw";
-    changelog = "https://git.tozt.net/rbw/plain/CHANGELOG.md?id=${finalAttrs.version}";
+    homepage = "https://github.com/TimotheFCN/rbw-ng";
+    changelog = "https://github.com/TimotheFCN/rbw-ng/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       albakham
