From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glusterfs: fix license
Date: Tue, 13 Oct 2026 13:00:10 +0000
Message-ID: <573594.patch.bdfc697a1692@nixpkgs.nixlore.dev>
In-Reply-To: <573594@nixpkgs.nixlore.dev>
References: <573594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573594/commits/bdfc697a1692897dc515978c97e66945da8b3c1d
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/gl/glusterfs/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glusterfs/package.nix b/pkgs/by-name/gl/glusterfs/package.nix
index 2bf514005d8d..4e7130c5f07e 100644
--- a/pkgs/by-name/gl/glusterfs/package.nix
+++ b/pkgs/by-name/gl/glusterfs/package.nix
@@ -264,7 +264,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Distributed storage system";
     homepage = "https://www.gluster.org";
-    license = lib.licenses.lgpl3Plus; # dual license: choice of lgpl3Plus or gpl2
+    license =
+      with lib.licenses;
+      OR [
+        lgpl3Plus
+        gpl2Only
+      ];
     maintainers = [ lib.maintainers.raskin ];
     platforms = with lib.platforms; linux ++ freebsd;
   };
