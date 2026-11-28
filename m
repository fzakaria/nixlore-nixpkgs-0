From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.myuplink: migrate to finalAttrs
Date: Sat, 28 Nov 2026 09:04:47 +0000
Message-ID: <594511.patch.85bde37c1ddc@nixpkgs.nixlore.dev>
In-Reply-To: <594511@nixpkgs.nixlore.dev>
References: <594511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594511/commits/85bde37c1ddc91f545e6c8ffb9672465a7bac52b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myuplink/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/myuplink/default.nix b/pkgs/development/python-modules/myuplink/default.nix
index dd5a77c22d04..a872f85b39f2 100644
--- a/pkgs/development/python-modules/myuplink/default.nix
+++ b/pkgs/development/python-modules/myuplink/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "myuplink";
   version = "0.8.0";
   pyproject = true;
@@ -14,13 +14,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pajzo";
     repo = "myuplink";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-/9gKaNvb8U15hGo1sar13dnJOgxQ2/Zd+uMcQnG2uC8=";
   };
 
   postPatch = ''
     substituteInPlace setup.cfg \
-      --replace-fail "%%VERSION_NO%%" "${version}"
+      --replace-fail "%%VERSION_NO%%" "${finalAttrs.version}"
   '';
 
   build-system = [ setuptools ];
@@ -32,8 +32,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to interact with the myUplink API";
     homepage = "https://github.com/pajzo/myuplink";
-    changelog = "https://github.com/pajzo/myuplink/releases/tag/${version}";
+    changelog = "https://github.com/pajzo/myuplink/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
