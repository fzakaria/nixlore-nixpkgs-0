From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.inotifyrecursive: use finalAttrs
Date: Tue, 07 Jul 2026 22:52:18 +0000
Message-ID: <539401.patch.ff205bf135eb@nixpkgs.nixlore.dev>
In-Reply-To: <539401@nixpkgs.nixlore.dev>
References: <539401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539401/commits/ff205bf135eba2b769c2668b05df93fd01a4f7a9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inotifyrecursive/default.nix        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/inotifyrecursive/default.nix b/pkgs/development/python-modules/inotifyrecursive/default.nix
index cb5b6f52b69e..790b302b7c04 100644
--- a/pkgs/development/python-modules/inotifyrecursive/default.nix
+++ b/pkgs/development/python-modules/inotifyrecursive/default.nix
@@ -6,14 +6,14 @@
   inotify-simple,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "inotifyrecursive";
   version = "0.3.5";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "osRQsxdpPkU4QW+Q6x14WFBtr+a4uIUDe9LdmuLa+h4=";
+    inherit (finalAttrs) pname version;
+    sha256 = "sha256-osRQsxdpPkU4QW+Q6x14WFBtr+a4uIUDe9LdmuLa+h4=";
   };
 
   build-system = [ setuptools ];
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   # No tests included
   doCheck = false;
-  pythonImportsCheck = [ pname ];
+  pythonImportsCheck = [ "inotifyrecursive" ];
 
   meta = {
     description = "Simple recursive inotify watches for Python";
@@ -30,4 +30,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ Flakebi ];
   };
-}
+})
