From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclone: fix build on Darwin
Date: Wed, 24 Jun 2026 09:06:47 +0000
Message-ID: <534867.patch.a9cc65417665@nixpkgs.nixlore.dev>
In-Reply-To: <534867@nixpkgs.nixlore.dev>
References: <534867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534867/commits/a9cc65417665dd3322cb8ce5087ce16deaf6c93d
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4513cdf164f0db87afc72a4036bcaa9ddc420d4f)
---
 pkgs/by-name/rc/rclone/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rc/rclone/package.nix b/pkgs/by-name/rc/rclone/package.nix
index ce8001b66b60..ff23cf4b785c 100644
--- a/pkgs/by-name/rc/rclone/package.nix
+++ b/pkgs/by-name/rc/rclone/package.nix
@@ -41,10 +41,13 @@ buildGoModule (finalAttrs: {
   ];
 
   buildInputs = lib.optional enableCmount (
-    if stdenv.hostPlatform.isDarwin then macfuse-stubs else fuse
+    # cgofuse uses the fuse2 header locations on darwin
+    if stdenv.hostPlatform.isDarwin then (macfuse-stubs.override { isFuse3 = false; }) else fuse3
   );
 
-  tags = lib.optionals enableCmount [ "cmount" ];
+  tags =
+    lib.optionals (!stdenv.hostPlatform.isDarwin) [ "fuse3" ]
+    ++ lib.optionals enableCmount [ "cmount" ];
 
   ldflags = [
     "-s"
