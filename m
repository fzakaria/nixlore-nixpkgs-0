From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wrapt: migrate to finalAttrs
Date: Sat, 07 Mar 2026 09:09:01 +0000
Message-ID: <497496.patch.8586cacdf591@nixpkgs.nixlore.dev>
In-Reply-To: <497496@nixpkgs.nixlore.dev>
References: <497496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497496/commits/8586cacdf5917305cbcf3a19d0966c6de1f1fd44
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wrapt/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wrapt/default.nix b/pkgs/development/python-modules/wrapt/default.nix
index e9c1a8b9dafa..92fdef74c688 100644
--- a/pkgs/development/python-modules/wrapt/default.nix
+++ b/pkgs/development/python-modules/wrapt/default.nix
@@ -8,7 +8,7 @@
   sphinx-rtd-theme,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: rec {
   pname = "wrapt";
   version = "2.1.2";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "GrahamDumpleton";
     repo = "wrapt";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-9qXlljAcbV9pggqukPSskPge4YXujCrG0EFSXYHXKAw=";
   };
 
@@ -39,8 +39,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module for decorators, wrappers and monkey patching";
     homepage = "https://github.com/GrahamDumpleton/wrapt";
-    changelog = "https://github.com/GrahamDumpleton/wrapt/releases/tag/${src.tag}";
+    changelog = "https://github.com/GrahamDumpleton/wrapt/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = [ ];
   };
-}
+})
