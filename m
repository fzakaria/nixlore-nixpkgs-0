From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarsum: add license
Date: Thu, 10 Sep 2026 23:26:18 +0000
Message-ID: <562026.patch.924d84e0e480@nixpkgs.nixlore.dev>
In-Reply-To: <562026@nixpkgs.nixlore.dev>
References: <562026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562026/commits/924d84e0e480551fa0955a67883600a117b0fcf2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/build-support/docker/tarsum.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/tarsum.nix b/pkgs/build-support/docker/tarsum.nix
index 8f169d0b1e88..e4ac7d2a2462 100644
--- a/pkgs/build-support/docker/tarsum.nix
+++ b/pkgs/build-support/docker/tarsum.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   go,
   docker,
@@ -47,6 +48,12 @@ stdenv.mkDerivation {
     };
   };
 
-  meta.platforms = go.meta.platforms;
-  meta.mainProgram = "tarsum";
+  meta = {
+    platforms = go.meta.platforms;
+    mainProgram = "tarsum";
+    license = with lib.licenses; [
+      asl20 # upstream
+      mit # nixpkgs wrapper
+    ];
+  };
 }
