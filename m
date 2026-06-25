From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] wasmtime{,_36}: use structuredAttrs for both variants
Date: Thu, 25 Jun 2026 20:22:25 +0000
Message-ID: <535388.patch.3b63a22964ec@nixpkgs.nixlore.dev>
In-Reply-To: <535388@nixpkgs.nixlore.dev>
References: <535388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535388/commits/3b63a22964ecaac3cebce1d291a7ac3db6f6f662
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix    | 2 ++
 pkgs/by-name/wa/wasmtime_36/package.nix | 2 --
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index e33892c355a1..c47781d2b50a 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -56,6 +56,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "lib"
   ];
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     installShellFiles
diff --git a/pkgs/by-name/wa/wasmtime_36/package.nix b/pkgs/by-name/wa/wasmtime_36/package.nix
index 31bd67c40308..91077251e357 100644
--- a/pkgs/by-name/wa/wasmtime_36/package.nix
+++ b/pkgs/by-name/wa/wasmtime_36/package.nix
@@ -5,8 +5,6 @@
 
 # NOTE: LTS Version EOL August 20 2027
 (wasmtime.override { variant = "lts-36"; }).overrideAttrs (old: {
-  __structuredAttrs = true;
-
   passthru = old.passthru // {
     updateScript = nix-update-script {
       extraArgs = [
