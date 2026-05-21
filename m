From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmensamenu: migrate to pyproject
Date: Thu, 21 May 2026 21:59:53 +0000
Message-ID: <522807.patch.1cf0065f1804@nixpkgs.nixlore.dev>
In-Reply-To: <522807@nixpkgs.nixlore.dev>
References: <522807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522807/commits/1cf0065f1804b9a0a2a0b5dbc79bd5945b360973
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmensamenu/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dm/dmensamenu/package.nix b/pkgs/by-name/dm/dmensamenu/package.nix
index 5c6d7da2451c..f83272c2523d 100644
--- a/pkgs/by-name/dm/dmensamenu/package.nix
+++ b/pkgs/by-name/dm/dmensamenu/package.nix
@@ -9,7 +9,7 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dmensamenu";
   version = "1.2.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dotlambda";
@@ -24,6 +24,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     })
   ];
 
+  build-system = with python3Packages; [ setuptools ];
+
   dependencies = with python3Packages; [
     requests
   ];
