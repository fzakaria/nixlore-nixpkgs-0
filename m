From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] simgrid: use sitePackages for python install path
Date: Mon, 26 Oct 2026 15:23:21 +0000
Message-ID: <579272.patch.86046716a1fa@nixpkgs.nixlore.dev>
In-Reply-To: <579272@nixpkgs.nixlore.dev>
References: <579272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579272/commits/86046716a1fae216aa58a88da68d0072313786e5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simgrid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simgrid/package.nix b/pkgs/by-name/si/simgrid/package.nix
index 8477302d1d02..99ff189b02ec 100644
--- a/pkgs/by-name/si/simgrid/package.nix
+++ b/pkgs/by-name/si/simgrid/package.nix
@@ -128,8 +128,8 @@ stdenv.mkDerivation rec {
     ''
     + lib.optionalString buildPythonBindings ''
       # manually install the python binding if requested.
-      mkdir -p $python/lib/python${lib.versions.majorMinor python3.version}/site-packages/
-      cp ./lib/simgrid.cpython*.so $python/lib/python${lib.versions.majorMinor python3.version}/site-packages/
+      mkdir -p $python/${python3.sitePackages}/
+      cp ./lib/simgrid.cpython*.so $python/${python3.sitePackages}/
     '';
 
   # improve debuggability if requested
