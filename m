From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vvvvvv: 2.4.3 -> 2.4.4-unstable-2026-08-11
Date: Mon, 23 Feb 2026 22:11:18 +0000
Message-ID: <493465.patch.4fcf6e2e51f5@nixpkgs.nixlore.dev>
In-Reply-To: <493465@nixpkgs.nixlore.dev>
References: <493465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493465/commits/4fcf6e2e51f5d738de975df457c83dd036b8772b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/490516
Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/vv/vvvvvv/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vv/vvvvvv/package.nix b/pkgs/by-name/vv/vvvvvv/package.nix
index 6a1a9fdf2278..fd4953794c91 100644
--- a/pkgs/by-name/vv/vvvvvv/package.nix
+++ b/pkgs/by-name/vv/vvvvvv/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   fetchurl,
+  fetchpatch,
   cmake,
   makeWrapper,
   copyDesktopItems,
@@ -17,16 +18,25 @@
 
 stdenv.mkDerivation rec {
   pname = "vvvvvv";
-  version = "2.4.3";
+  version = "2.4.4-unstable-2026-08-11";
 
   src = fetchFromGitHub {
     owner = "TerryCavanagh";
     repo = "VVVVVV";
-    rev = version;
-    hash = "sha256-IEspPNsKGWgukqmnb6nDORRetQp9jvUzJ/mSOTLGdmQ=";
+    rev = "75ceaec54ea8664736d08146ec2f1ce1b84afec7";
+    hash = "sha256-CXnmCZ+HMW+55R74jPlcSj4wTalTQZUDytz6lUtT7CI=";
     fetchSubmodules = true;
   };
 
+  patches = [
+    (fetchpatch {
+      name = "use-vendored-lodepng.patch"; # Not packaged in nixpkgs atm
+      url = "https://github.com/TerryCavanagh/VVVVVV/commit/d9a3158f6a85737bd99a94af765a85798d85671c.patch";
+      hash = "sha256-nyLBfhURAr8UGkSKHkdD7WmIVxD7AAldkI7efk0PDBk=";
+      revert = true;
+    })
+  ];
+
   dataZip = fetchurl {
     url = "https://thelettervsixtim.es/makeandplay/data.zip";
     name = "data.zip";
