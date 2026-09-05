From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] httptoolkit: bump electron version to v42
Date: Sat, 05 Sep 2026 17:35:05 +0000
Message-ID: <560265.patch.42ef0ef7a2fa@nixpkgs.nixlore.dev>
In-Reply-To: <560265@nixpkgs.nixlore.dev>
References: <560265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560265/commits/42ef0ef7a2faba4a6da24d5b3b10d691ad986819
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90118b01c66b7c9033111938b00a0eb1bfd564df)
---
 pkgs/by-name/ht/httptoolkit/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ht/httptoolkit/package.nix b/pkgs/by-name/ht/httptoolkit/package.nix
index 8194b6a66a7d..c72ffcc910c4 100644
--- a/pkgs/by-name/ht/httptoolkit/package.nix
+++ b/pkgs/by-name/ht/httptoolkit/package.nix
@@ -10,14 +10,14 @@
   makeWrapper,
   xcbuild,
 
-  electron_41,
+  electron_42,
   httptoolkit-server,
 }:
 
 let
-  electron = electron_41;
+  electron = electron_42;
 in
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "httptoolkit";
 
   # update together with httptoolkit-server
@@ -27,7 +27,7 @@ buildNpmPackage rec {
   src = fetchFromGitHub {
     owner = "httptoolkit";
     repo = "httptoolkit-desktop";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-WEl0DGYdq1qa5zNEVO6L8TW6lgNTI0NdL0YXeR3Z0BI=";
   };
 
@@ -103,7 +103,7 @@ buildNpmPackage rec {
       terminal = false;
       icon = "httptoolkit";
       startupWMClass = "HTTP Toolkit";
-      comment = meta.description;
+      comment = finalAttrs.meta.description;
       categories = [ "Development" ];
       startupNotify = true;
     })
@@ -117,4 +117,4 @@ buildNpmPackage rec {
     maintainers = with lib.maintainers; [ tomasajt ];
     platforms = electron.meta.platforms;
   };
-}
+})
