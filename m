From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geographiclib: fix multi-output CMake import prefix
Date: Wed, 15 Jul 2026 16:38:11 +0000
Message-ID: <542288.patch.683e8fa08bbd@nixpkgs.nixlore.dev>
In-Reply-To: <542288@nixpkgs.nixlore.dev>
References: <542288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542288/commits/683e8fa08bbd9e88785228618c6ea3deb62dc6c5
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dev/out output split moved lib/cmake into $dev while the shared library and executables stayed in $out. The exported targets file uses relative ${_IMPORT_PREFIX} paths, so find_package(GeographicLib) resolved libraries and binaries under $dev and failed to link.

Drop the dev output so lib/cmake ships alongside the library in $out and ${_IMPORT_PREFIX} resolves correctly; keep the doc output split off.

Assisted-by: Claude Code Opus 4.8
---
 pkgs/by-name/ge/geographiclib/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ge/geographiclib/package.nix b/pkgs/by-name/ge/geographiclib/package.nix
index 9f915f128d89..34069f754fd7 100644
--- a/pkgs/by-name/ge/geographiclib/package.nix
+++ b/pkgs/by-name/ge/geographiclib/package.nix
@@ -18,7 +18,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   outputs = [
-    "dev"
     "doc"
     "out"
   ];
