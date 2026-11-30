From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-26.05] navidrome: 0.64.2 -> 0.65.0
Date: Mon, 30 Nov 2026 17:16:49 +0000
Message-ID: <595675.patch.05fcda681b83@nixpkgs.nixlore.dev>
In-Reply-To: <595675@nixpkgs.nixlore.dev>
References: <595675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595675/commits/05fcda681b839db0de47603fdc020b18276b2a04
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a83b37)
Co-authored-by: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
---
 pkgs/by-name/na/navidrome/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index 25e57eba5f7e..aec14c422ee7 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -20,28 +20,23 @@
 
 buildGo127Module (finalAttrs: {
   pname = "navidrome";
-  version = "0.64.2";
+  version = "0.65.0";
 
   src = fetchFromGitHub {
     owner = "navidrome";
     repo = "navidrome";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6667wi23YSPdF/LL5k7VmYEAM5rxQYjqlvAtg5vJzj4=";
+    hash = "sha256-yJtIVKwZ9aqxjwWmSCtMQbbNggYgzHoS0xHY12PsR1M=";
   };
 
-  patches = [
-    # remove once version > 0.64.2
-    ./6221.patch
-  ];
-
-  vendorHash = "sha256-/3NhF/OHDxWrciN5GdROiO1yhjjdm5F5ntW7h6tzFGc=";
+  vendorHash = "sha256-VtInoZcG4ehWW4/AcM7+4SDNxFCRPrQ8qrTfQOOFNEg=";
 
   npmRoot = "ui";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/ui";
-    hash = "sha256-uRF9cf6HZE0gyCvGTEZ520d2gMsxmccEYLJBgc47pMg=";
+    hash = "sha256-gCyJmYRCUv7jc4ku1IhBbaUnX80Oyy9NQEtxRQI6nO0=";
   };
 
   nativeBuildInputs = [
@@ -65,6 +60,7 @@ buildGo127Module (finalAttrs: {
 
   excludedPackages = [
     "plugins"
+    "tools/ctxvariant"
   ];
 
   ldflags = [
