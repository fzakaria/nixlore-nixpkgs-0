From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multimarkdown: 6.7.0 -> 6.8.0
Date: Tue, 13 Oct 2026 16:46:16 +0000
Message-ID: <573657.patch.fb735d963bdf@nixpkgs.nixlore.dev>
In-Reply-To: <573657@nixpkgs.nixlore.dev>
References: <573657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573657/commits/fb735d963bdffa65f6c145223f1069f7d61d15ac
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multimarkdown/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mu/multimarkdown/package.nix b/pkgs/by-name/mu/multimarkdown/package.nix
index 249d6ee7b7e3..119cf8500896 100644
--- a/pkgs/by-name/mu/multimarkdown/package.nix
+++ b/pkgs/by-name/mu/multimarkdown/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   perl,
   pkg-config,
@@ -10,23 +9,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "multimarkdown";
-  version = "6.7.0";
+  version = "6.8.0";
 
   src = fetchFromGitHub {
     owner = "fletcher";
     repo = "MultiMarkdown-6";
     tag = finalAttrs.version;
-    hash = "sha256-b6yCn0NFpONI7WwfjDOc0d2nCKMIiUXi+rsnytiNc0Q=";
+    hash = "sha256-kZM3OuGCJaBoUYvACAaKqQgMVHWWcVmQhWczWZvkIJ8=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "multimarkdown-fix-cmake-4.patch";
-      url = "https://github.com/fletcher/MultiMarkdown-6/commit/655c0908155758e7c94858af2fb99dc992709075.patch";
-      hash = "sha256-d1b5NcBQDVnbmTvVnPyiTS8aSx/VGgRLHD0nSs+JksI=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs tools/enumsToPerl.pl
   '';
