From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stargate-libcds: fix build failure on `aarch64-*`
Date: Thu, 17 Sep 2026 07:27:03 +0000
Message-ID: <564130.patch.3f476a47d046@nixpkgs.nixlore.dev>
In-Reply-To: <564130@nixpkgs.nixlore.dev>
References: <564130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564130/commits/3f476a47d04672280269c661f55eb1380dd5c82a
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* set `PLAT_FLAGS` to default of empty string. Append gcc flags
  as necessary depending on the `hostPlatform`

Resolves: #564129
---
 pkgs/by-name/st/stargate-libcds/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/stargate-libcds/package.nix b/pkgs/by-name/st/stargate-libcds/package.nix
index 7402befafb96..a024dcea2c09 100644
--- a/pkgs/by-name/st/stargate-libcds/package.nix
+++ b/pkgs/by-name/st/stargate-libcds/package.nix
@@ -17,11 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   # Fix 'error: unrecognized command line option' in platforms other than x86
-  env = lib.optionalAttrs stdenv.hostPlatform.isx86_64 {
-    PLAT_FLAGS = toString [
-      "-mfpmath=sse"
-      "-mssse3"
-    ];
+  env = {
+    PLAT_FLAGS = toString (
+      [ ]
+      ++ lib.optional stdenv.hostPlatform.isx86_64 [
+        "-mfpmath=sse"
+        "-mssse3"
+      ]
+    );
   };
 
   patches = [
