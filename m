From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] mir: Restrict supported platforms to LE-only
Date: Wed, 05 Nov 2025 21:33:52 +0000
Message-ID: <458949.patch.b95917792f03@nixpkgs.nixlore.dev>
In-Reply-To: <458949@nixpkgs.nixlore.dev>
References: <458949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458949/commits/b95917792f037e1eebffe0bde7f4d085ef2d6b4a
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation of supported buffer formats for non-LE is marked as a TODO. Builds, but tests fail and compositors fail to start.
---
 pkgs/servers/mir/common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 944242dceed3..f28c27aded5b 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -238,7 +238,9 @@ stdenv.mkDerivation (finalAttrs: {
       onny
       OPNA2608
     ];
-    platforms = lib.platforms.linux;
+    # Onle LE has valid graphics buffer formats
+    # https://github.com/canonical/mir/blob/ba8e83f75084379dec8e23131fdf04fa4a4567ac/src/platforms/common/server/shm_buffer.cpp#L61-L65
+    platforms = lib.lists.intersectLists lib.platforms.linux lib.platforms.littleEndian;
     pkgConfigModules = [
       "miral"
       "mircommon"
