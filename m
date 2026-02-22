From: "tobil4sk" <tobil4sk@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hashlink: remove unneeded patch
Date: Sun, 22 Feb 2026 05:17:30 +0000
Message-ID: <492942.patch.c696ad86bb4c@nixpkgs.nixlore.dev>
In-Reply-To: <492942@nixpkgs.nixlore.dev>
References: <492942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492942/commits/c696ad86bb4cf228fabdd1f5598a1a75bb7d8692
X-GitHub-Login: tobil4sk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This compilation issue was fixed in hashlink 1.15
---
 pkgs/by-name/ha/hashlink/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/ha/hashlink/package.nix b/pkgs/by-name/ha/hashlink/package.nix
index bb880c217bfd..ed3023382bff 100644
--- a/pkgs/by-name/ha/hashlink/package.nix
+++ b/pkgs/by-name/ha/hashlink/package.nix
@@ -28,14 +28,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-nVr+fDdna8EEHvIiXsccWFRTYzXfb4GG1zrfL+O6zLA=";
   };
 
-  # incompatible pointer type error: const char ** -> const void **
-  postPatch = ''
-    substituteInPlace libs/sqlite/sqlite.c \
-     --replace-warn \
-       "sqlite3_prepare16_v2(db->db, sql, -1, &r->r, &tl)" \
-       "sqlite3_prepare16_v2(db->db, sql, -1, &r->r, (const void**)&tl)"
-  '';
-
   buildInputs = [
     libGL
     libGLU
