From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wamr: use nix-update-script
Date: Tue, 01 Dec 2026 20:19:23 +0000
Message-ID: <596245.patch.959bf3a8e356@nixpkgs.nixlore.dev>
In-Reply-To: <596245@nixpkgs.nixlore.dev>
References: <596245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596245/commits/959bf3a8e356e93563e909a39162af25ace5d8f4
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wamr/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/wa/wamr/package.nix b/pkgs/by-name/wa/wamr/package.nix
index 9591ce2ed562..e137ad048714 100644
--- a/pkgs/by-name/wa/wamr/package.nix
+++ b/pkgs/by-name/wa/wamr/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,6 +48,13 @@ stdenv.mkDerivation (finalAttrs: {
       cd ${sourceDir}
     '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^WAMR-(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
   meta = {
     description = "WebAssembly Micro Runtime";
     homepage = "https://github.com/wasm-micro-runtime/wasm-micro-runtime";
