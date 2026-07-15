From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] supercell-wx: drop geographiclib single-output workaround
Date: Wed, 15 Jul 2026 16:38:12 +0000
Message-ID: <542288.patch.90791e4c643f@nixpkgs.nixlore.dev>
In-Reply-To: <542288@nixpkgs.nixlore.dev>
References: <542288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542288/commits/90791e4c643f5d15154389a5114055f9cb7d71f2
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

geographiclib now ships its CMake package files alongside the shared library in $out, so find_package(GeographicLib) works with the default multi-output package.

Assisted-by: Claude Code Opus 4.8
---
 pkgs/by-name/su/supercell-wx/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 9631281f6046..3425406e42e6 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -126,10 +126,7 @@ buildStdenv.mkDerivation (finalAttrs: {
     boost
     bzip2
     geos
-    # FIXME: split outputs aren't working with find_package. Possibly related to nixpkgs/issues/144170 ?
-    (geographiclib.overrideAttrs {
-      outputs = [ "out" ];
-    })
+    geographiclib
     glew
     glm
     gtest
