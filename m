From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.paragraphs: migrate to finalAttrs
Date: Fri, 30 Oct 2026 00:05:14 +0000
Message-ID: <580736.patch.880b9df7940b@nixpkgs.nixlore.dev>
In-Reply-To: <580736@nixpkgs.nixlore.dev>
References: <580736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580736/commits/880b9df7940b0b9f9a1c4dc0c8bb5edf94cf436a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paragraphs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/paragraphs/default.nix b/pkgs/development/python-modules/paragraphs/default.nix
index b21a522e1da4..f7a98864e180 100644
--- a/pkgs/development/python-modules/paragraphs/default.nix
+++ b/pkgs/development/python-modules/paragraphs/default.nix
@@ -6,7 +6,7 @@
   uv-build,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "paragraphs";
   version = "1.1.0";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ShayHill";
     repo = "paragraphs";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-iRrHTqM7goJ1Ep1dbVo9PwDe0mXpnrj80UV6UDnws14=";
   };
 
@@ -32,8 +32,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to incorporate long strings";
     homepage = "https://github.com/ShayHill/paragraphs";
-    changelog = "https://github.com/ShayHill/paragraphs/releases/tag/${src.tag}";
+    changelog = "https://github.com/ShayHill/paragraphs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
