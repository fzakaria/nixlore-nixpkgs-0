From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] warp-plus: mark broken
Date: Fri, 13 Feb 2026 15:48:23 +0000
Message-ID: <490142.patch.3397a923fa31@nixpkgs.nixlore.dev>
In-Reply-To: <490142@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142/commits/3397a923fa3169ada63247e95ec0cf274aaba6c2
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package fails to build with supported Go versions.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/wa/warp-plus/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
index 92d1ec98ffec..bff8e800cbc8 100644
--- a/pkgs/by-name/wa/warp-plus/package.nix
+++ b/pkgs/by-name/wa/warp-plus/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo124Module,
+  buildGoModule,
   fetchFromGitHub,
 
   nix-update-script,
@@ -9,7 +9,7 @@
 
 # fails with go 1.25, downgrade to 1.24
 # error tls.ConnectionState: struct field count mismatch: 17 vs 16
-buildGo124Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "warp-plus";
   version = "1.2.6-unstable-2025-11-17";
 
@@ -57,5 +57,6 @@ buildGo124Module (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ phanirithvij ];
     mainProgram = "warp-plus";
+    broken = true;
   };
 })
