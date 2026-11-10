From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dim: fix build with system zstd
Date: Tue, 10 Nov 2026 16:49:15 +0000
Message-ID: <586249.patch.ace13fb729c7@nixpkgs.nixlore.dev>
In-Reply-To: <586249@nixpkgs.nixlore.dev>
References: <586249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586249/commits/ace13fb729c74c1e467c0fa95fdcd1502c9c8779
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dim/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dim/package.nix b/pkgs/by-name/di/dim/package.nix
index 47125b00b1d8..ded73dcd09f3 100644
--- a/pkgs/by-name/di/dim/package.nix
+++ b/pkgs/by-name/di/dim/package.nix
@@ -12,6 +12,7 @@
   libvaSupport ? stdenv.hostPlatform.isLinux,
   libva,
   fetchpatch,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -84,7 +85,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     git
   ];
 
-  buildInputs = [ sqlite ] ++ lib.optional libvaSupport libva;
+  buildInputs = [
+    sqlite
+    zstd
+  ]
+  ++ lib.optional libvaSupport libva;
 
   buildFeatures = lib.optional libvaSupport "vaapi";
 
