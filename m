From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zensical: 0.0.62 -> 0.0.72
Date: Mon, 26 Oct 2026 05:19:10 +0000
Message-ID: <579090.patch.85b7b5f6ed00@nixpkgs.nixlore.dev>
In-Reply-To: <579090@nixpkgs.nixlore.dev>
References: <579090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579090/commits/85b7b5f6ed00489be1f604cd9539bcf0114b0d44
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zensical/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index 5ba7f4282d97..387cbd0b0d4c 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -10,6 +10,7 @@
   deepmerge,
   jinja2,
   markdown,
+  pathspec,
   pygments,
   pymdown-extensions,
   pyyaml,
@@ -18,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zensical";
-  version = "0.0.62";
+  version = "0.0.72";
   pyproject = true;
 
   # We fetch from PyPi, because GitHub repo does not contain all sources.
@@ -26,12 +27,12 @@ buildPythonPackage (finalAttrs: {
   # We could combine sources, but then nix-update won't work.
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-JEkTXqwWHrBTvxE435lLGHlOerQg9zlBplumbkOzdhM=";
+    hash = "sha256-KAH82Lrsbk0UraET4DpvtMbsLvolGNwK6U7lTtcclPE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Ic8dAm55ib4X3fJ0ckOwp1fchpq2t1gN0DRVnrSiXUg=";
+    hash = "sha256-jedNaGBR3sjVt5CrNlTgDax0KmFnqJEgkMsBiGWHhPc=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -44,6 +45,7 @@ buildPythonPackage (finalAttrs: {
     deepmerge
     jinja2
     markdown
+    pathspec
     pygments
     pymdown-extensions
     pyyaml
