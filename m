From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] far2l: 2.8.0 -> 2.8.0-unstable-12-07-2026
Date: Sun, 28 Jun 2026 19:44:13 +0000
Message-ID: <536419.patch.38d42ccc1803@nixpkgs.nixlore.dev>
In-Reply-To: <536419@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419/commits/38d42ccc1803f081492b01c1cf9d35c1c9c27d9a
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/fa/far2l/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index b2211bcff028..493d65f82e11 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -16,6 +16,7 @@
   bzip2,
   gnutar,
   xz,
+  nix-update-script,
 
   # Backend options
   withTTYX ? true,
@@ -84,23 +85,15 @@
 
 stdenv.mkDerivation rec {
   pname = "far2l";
-  version = "2.8.0";
+  version = "2.8.0-unstable-12-07-2026";
 
   src = fetchFromGitHub {
     owner = "elfmz";
     repo = "far2l";
-    tag = "v_${version}";
-    hash = "sha256-LP+agJrYxjH6vLAg6cJTU4/9jYGF9iaZzxA7hozDKNY=";
+    rev = "bcfe026fe1d0631a59631bca9d48da38ee23f222";
+    hash = "sha256-x0XblY613XrGDUz/HZ7bWGp8ZJ/HYr8vmZKDhGAFNfE=";
   };
 
-  patches = [
-    # Fix sudo helper stealing TTY input in mortal mode, see https://github.com/elfmz/far2l/issues/3425
-    (fetchpatch {
-      url = "https://github.com/elfmz/far2l/commit/d9f96544adf36d93de813f2f918b78a6f37c61e4.patch";
-      sha256 = "sha256-hkFunNxey7A47va8Rm0ZOknM0jPuuT9AL5nfXdssE8s=";
-    })
-  ];
-
   postPatch = ''
     chmod +x far2l/bootstrap/*.sh
     patchShebangs far2l/bootstrap/view.sh
@@ -244,6 +237,8 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = "--version=branch=master"; };
+
   meta = {
     description = "Linux port of FAR Manager v2 with enhanced plugin support";
     homepage = "https://github.com/elfmz/far2l";
