From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311: 3.11.17 -> 3.11.18
Date: Wed, 28 Oct 2026 12:10:57 +0000
Message-ID: <580027.patch.f911d6929fd9@nixpkgs.nixlore.dev>
In-Reply-To: <580027@nixpkgs.nixlore.dev>
References: <580027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580027/commits/f911d6929fd9eeb86bec8e1040d5d287c5ab59bf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.11.18/whatsnew/changelog.html

Fixes: CVE-2026-114583, CVE-2026-115557
---
 pkgs/development/interpreters/python/cpython/default.nix | 4 ++--
 pkgs/development/interpreters/python/default.nix         | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 7acb84279f18..d063693af602 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -395,11 +395,11 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals (pythonAtLeast "3.13") [
     ./3.13/virtualenv-permissions.patch
   ]
-  ++ optionals (mimetypesSupport && (pythonOlder "3.12" || pythonAtLeast "3.16")) [
+  ++ optionals (mimetypesSupport && pythonAtLeast "3.16") [
     # Make the mimetypes module refer to the right file
     ./mimetypes.patch
   ]
-  ++ optionals (mimetypesSupport && pythonAtLeast "3.12" && pythonOlder "3.16") [
+  ++ optionals (mimetypesSupport && pythonOlder "3.16") [
     ./3.14/mimetypes.patch
   ]
   ++ optionals (hasDistutilsCxxPatch && pythonOlder "3.12") [
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 21433585395e..0583c54f97c5 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -35,10 +35,10 @@
       sourceVersion = {
         major = "3";
         minor = "11";
-        patch = "17";
+        patch = "18";
         suffix = "";
       };
-      hash = "sha256-v7dK05764nzaUQ8TSrQI4A+ZksVoUc/Asc21ZG2hFZk==";
+      hash = "sha256-kSDgplOGj242mNNs3ZnlpYkD7JRp5EjyHZj3sW2PopA=";
       inherit passthruFun;
     };
 
