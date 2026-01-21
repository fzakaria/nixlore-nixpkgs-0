From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.agate: 1.14.0 -> 1.14.1
Date: Wed, 21 Jan 2026 21:43:46 +0000
Message-ID: <482431.patch.eb55e9cb683b@nixpkgs.nixlore.dev>
In-Reply-To: <482431@nixpkgs.nixlore.dev>
References: <482431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482431/commits/eb55e9cb683b54e61f2caf28a41527b7dc6059a6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/agate/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/agate/default.nix b/pkgs/development/python-modules/agate/default.nix
index 34659ff19f3e..ccb4a218fbdb 100644
--- a/pkgs/development/python-modules/agate/default.nix
+++ b/pkgs/development/python-modules/agate/default.nix
@@ -13,21 +13,20 @@
   pyicu,
   pytestCheckHook,
   python-slugify,
-  pythonOlder,
   pytimeparse,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "agate";
-  version = "1.14.0";
+  version = "1.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wireservice";
     repo = "agate";
-    tag = version;
-    hash = "sha256-Pp5pUOycDGzymIvwWoDAaOomTsxAfDNdSGwOG5a25Hc=";
+    tag = finalAttrs.version;
+    hash = "sha256-REo26vSWFzWsvJzmqlc5A5xEYA2TebQFW6jFRIbH53I=";
   };
 
   build-system = [ setuptools ];
@@ -59,8 +58,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python data analysis library that is optimized for humans instead of machines";
     homepage = "https://github.com/wireservice/agate";
-    changelog = "https://github.com/wireservice/agate/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/wireservice/agate/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = with lib.licenses; [ mit ];
     maintainers = [ ];
   };
-}
+})
