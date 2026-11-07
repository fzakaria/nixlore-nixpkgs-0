From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python312: 3.12.15 -> 3.12.16
Date: Sat, 07 Nov 2026 14:47:12 +0000
Message-ID: <584522.patch.9a35ff519f8a@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/9a35ff519f8a8a33b77cae415388756ab2760a83
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.12.16/whatsnew/changelog.html

Fixes: CVE-2026-114583, CVE-2026-115557, CVE-2026-12345
(cherry picked from commit 240b38717c975c84f0832bd9fb58b4e9e87923b5)
---
 pkgs/development/interpreters/python/cpython/default.nix | 4 ++--
 pkgs/development/interpreters/python/default.nix         | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 2936fa780f65..6b79064f85f9 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -392,11 +392,11 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals (pythonAtLeast "3.13") [
     ./3.13/virtualenv-permissions.patch
   ]
-  ++ optionals (mimetypesSupport && (pythonOlder "3.13" || pythonAtLeast "3.16")) [
+  ++ optionals (mimetypesSupport && (pythonOlder "3.12" || pythonAtLeast "3.16")) [
     # Make the mimetypes module refer to the right file
     ./mimetypes.patch
   ]
-  ++ optionals (mimetypesSupport && pythonAtLeast "3.13" && pythonOlder "3.16") [
+  ++ optionals (mimetypesSupport && pythonAtLeast "3.12" && pythonOlder "3.16") [
     ./3.14/mimetypes.patch
   ]
   ++ optionals (hasDistutilsCxxPatch && pythonOlder "3.12") [
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 9084d4d746ce..b0f038842ad4 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -59,10 +59,10 @@
       sourceVersion = {
         major = "3";
         minor = "12";
-        patch = "15";
+        patch = "16";
         suffix = "";
       };
-      hash = "sha256-wsQyGWH6sPuZnWbgzs9SHCqzmUx5koc+qZ4wbBCU/Vo=";
+      hash = "sha256-tXlpFdxF/3Rc+06ZCn58k9b1RjKKECzjFEjWnrw3V1w=";
       inherit passthruFun;
     };
 
