From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.python-ldap: 3.4.5 -> 3.4.6
Date: Sun, 17 May 2026 21:11:07 +0000
Message-ID: <521373.patch.b5c57c52c8bf@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/b5c57c52c8bf0af4ef51b3f5a5023d07611ac29c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-ldap/python-ldap/releases/tag/python-ldap-3.4.6
---
 .../python-modules/python-ldap/default.nix    | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index 26cba5d602e9..3e067291bab6 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -19,28 +19,18 @@
   jaraco-functools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-ldap";
-  version = "3.4.5";
+  version = "3.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-ldap";
     repo = "python-ldap";
-    tag = "python-ldap-${version}";
-    hash = "sha256-olRu5HacRKaAcNbQczA+UCbDxhySUOO7qH0KdWlSbT0=";
+    tag = "python-ldap-${finalAttrs.version}";
+    hash = "sha256-j0viogO02O8G53ORq0u1U+B5I0mcpuB+E1Xvl7ZQKQw=";
   };
 
-  patches = [
-    # https://github.com/python-ldap/python-ldap/pull/605
-    ./python-3.14.patch
-  ];
-
-  postPatch = ''
-    # unused in 3.4.5; https://github.com/python-ldap/python-ldap/pull/597
-    sed -i "/setuptools-scm/d" pyproject.toml
-  '';
-
   build-system = [
     distutils
     setuptools
@@ -80,8 +70,8 @@ buildPythonPackage rec {
     description = "Python modules for implementing LDAP clients";
     downloadPage = "https://github.com/python-ldap/python-ldap";
     homepage = "https://www.python-ldap.org/";
-    changelog = "https://github.com/python-ldap/python-ldap/releases/tag/python-ldap-${version}";
+    changelog = "https://github.com/python-ldap/python-ldap/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.psfl;
     maintainers = [ ];
   };
-}
+})
