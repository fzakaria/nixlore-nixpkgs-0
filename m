From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fusepy: skip imports check on darwin
Date: Thu, 25 Jun 2026 08:59:22 +0000
Message-ID: <535196.patch.8e4f6c078d1b@nixpkgs.nixlore.dev>
In-Reply-To: <535196@nixpkgs.nixlore.dev>
References: <535196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535196/commits/8e4f6c078d1bc0d813a6e6017ce4cfccbd8cc373
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Importing fusepy in the build sandbox cannot find the required runtime
libraries.
---
 pkgs/development/python-modules/fusepy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fusepy/default.nix b/pkgs/development/python-modules/fusepy/default.nix
index 492418fdd3aa..51691711da24 100644
--- a/pkgs/development/python-modules/fusepy/default.nix
+++ b/pkgs/development/python-modules/fusepy/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
   # No tests included
   doCheck = false;
 
-  pythonImportsCheck = [ "fuse" ];
+  pythonImportsCheck = lib.optionals (!stdenv.hostPlatform.isDarwin) [ "fuse" ];
 
   meta = {
     description = "Simple ctypes bindings for FUSE";
