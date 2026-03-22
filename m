From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc: unstable-2023-06-14 -> unstable-2025-10-01
Date: Sun, 22 Mar 2026 19:36:39 +0000
Message-ID: <502285.patch.87c6bb09c9d8@nixpkgs.nixlore.dev>
In-Reply-To: <502285@nixpkgs.nixlore.dev>
References: <502285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502285/commits/87c6bb09c9d87e29186aa4c59fdcf780b2e32da7
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes rakitzis/rc#117 that fixes the hydra build broken by
gcc-15 migration.

https://hydra.nixos.org/build/324324334.
https://github.com/rakitzis/rc/pull/117
https://github.com/rakitzis/rc/compare/4aaba1a..2bab312
---
 pkgs/by-name/rc/rc/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/rc/rc/package.nix b/pkgs/by-name/rc/rc/package.nix
index 3c642fc40163..65d4a9e94dcb 100644
--- a/pkgs/by-name/rc/rc/package.nix
+++ b/pkgs/by-name/rc/rc/package.nix
@@ -31,13 +31,13 @@ assert
 assert (lineEditingLibrary == "readline") -> readlineSupport;
 stdenv.mkDerivation (finalAttrs: {
   pname = "rc";
-  version = "unstable-2023-06-14";
+  version = "unstable-2025-10-01";
 
   src = fetchFromGitHub {
     owner = "rakitzis";
     repo = "rc";
-    rev = "4aaba1a9cb9fdbb8660696a87850836ffdb09599";
-    hash = "sha256-Yql3mt7hTO2W7wTfPje+X2zBGTHiNXGGXYORJewJIM8=";
+    rev = "2bab312ea11cb77d2654a731357842971c0b5d18";
+    hash = "sha256-ViyO3i7P2RU5HZvbenANOT1WTF7JCLexeqeHPUT8PCQ=";
   };
 
   outputs = [
@@ -45,13 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/rakitzis/rc/commit/2bab312ea11cb77d2654a731357842971c0b5d18.patch";
-      hash = "sha256-LpnrsvJH/0CRS0bCgoZT2Dkac6AZH8DZIPU4MQ5MP0I=";
-    })
-  ];
-
   # TODO: think on a less ugly fixup
   postPatch = ''
     ed -v -s Makefile << EOS
