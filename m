From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] osgqt: switch to lgpl + exception
Date: Sat, 04 Oct 2025 14:58:16 +0000
Message-ID: <448555.patch.26dcd1eac7f2@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/26dcd1eac7f242dc88419444f4b4718d1d7b6ca4
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osgqt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/osgqt/package.nix b/pkgs/by-name/os/osgqt/package.nix
index 12e88648edd8..b672cf61cdb5 100644
--- a/pkgs/by-name/os/osgqt/package.nix
+++ b/pkgs/by-name/os/osgqt/package.nix
@@ -42,7 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Qt bindings for OpenSceneGraph";
     homepage = "https://github.com/openscenegraph/osgQt";
-    license = "OpenSceneGraph Public License - free LGPL-based license";
+    license = with lib.licenses; [
+      lgpl21Only
+      wxWindowsException31
+    ];
     maintainers = [ lib.maintainers.nim65s ];
     platforms = lib.platforms.unix;
   };
