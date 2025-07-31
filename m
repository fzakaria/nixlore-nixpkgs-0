From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] models-dev: move patches to top-level deviration
Date: Thu, 31 Jul 2025 08:57:10 +0000
Message-ID: <429782.patch.2ee71ec9a1db@nixpkgs.nixlore.dev>
In-Reply-To: <429782@nixpkgs.nixlore.dev>
References: <429782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429782/commits/2ee71ec9a1db5ebfcb9ec68038771f877bb7f1f3
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 2743ffc346a1c51b66feec0574f1a3f7e8cff76a
---
 pkgs/by-name/mo/models-dev/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index d93944c884a2..2ee9122868f2 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -41,13 +41,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     dontConfigure = true;
 
-    patches = [
-      # In bun 1.2.13 (release-25.05) HTML entrypoints get content hashes
-      # appended → index.html becomes index-pq8vj7za.html in ./dist. So, we
-      # rename the index file back to index.html
-      ./post-build-rename-index-file.patch
-    ];
-
     buildPhase = ''
       runHook preBuild
 
@@ -80,6 +73,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ bun ];
 
+  patches = [
+    # In bun 1.2.13 (release-25.05) HTML entrypoints get content hashes
+    # appended → index.html becomes index-pq8vj7za.html in ./dist. So, we
+    # rename the index file back to index.html
+    ./post-build-rename-index-file.patch
+  ];
+
   configurePhase = ''
     runHook preConfigure
 
