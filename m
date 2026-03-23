From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.qtile: move propagated python build inputs to dependencies
Date: Mon, 23 Mar 2026 00:14:10 +0000
Message-ID: <502350.patch.4f063f2062d7@nixpkgs.nixlore.dev>
In-Reply-To: <502350@nixpkgs.nixlore.dev>
References: <502350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502350/commits/4f063f2062d78b8ca5711803aa49ed93025e6728
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index eb0fd1838e1b..7d90f5aaf6ab 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -98,7 +98,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = extraPackages ++ [
+    aiohttp
     (cairocffi.override { withXcffib = true; })
+    cffi
     dbus-fast
     iwlib
     libcst
@@ -122,8 +124,6 @@ buildPythonPackage (finalAttrs: {
 
   propagatedBuildInputs = [
     wayland-protocols
-    cffi
-    aiohttp
   ];
 
   pythonImportsCheck = [ "libqtile" ];
