From: "yuannan" <brandon@emergence.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dislocker: 0.7.3-unstable-2025-09-07 -> 0.7.3-unstable-2026-08-31
Date: Sat, 17 Oct 2026 14:09:40 +0000
Message-ID: <575277.patch.86eb0ada2aa7@nixpkgs.nixlore.dev>
In-Reply-To: <575277@nixpkgs.nixlore.dev>
References: <575277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575277/commits/86eb0ada2aa7ae894a73b3c09c8a633bbdfd4d33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9cdd740cde4d323314878cc0d6676f52bff4d779)
---
 pkgs/by-name/di/dislocker/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index cb6450ee6a2d..9b44fbdc4ada 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -6,17 +6,18 @@
   pkg-config,
   fuse3,
   mbedtls,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dislocker";
-  version = "0.7.3-unstable-2025-09-07";
+  version = "0.7.3-unstable-2026-08-31";
 
   src = fetchFromGitHub {
     owner = "Aorimn";
     repo = "dislocker";
-    rev = "4ff070f0ea9e56948ab316fb76b91f54dd6727aa";
-    hash = "sha256-hrIt5D9YjBWs0Q9chWGQM2bo1SZ7qLCd898zFHWWcqA=";
+    rev = "0706462db88efe8df88150e4c3e4332b808f4581";
+    hash = "sha256-lH2BdMcseZDw5gtzY5V0Gyy4MS0I8Vlyb0uZkkZdcbM=";
   };
 
   nativeBuildInputs = [
@@ -31,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-DFUSE_DARWIN_ENABLE_EXTENSIONS=0";
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Read BitLocker encrypted partitions in Linux";
     homepage = "https://github.com/Aorimn/dislocker";
