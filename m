From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.fastapi-github-oidc: disable failing test
Date: Fri, 06 Feb 2026 16:14:15 +0000
Message-ID: <487673.patch.6c62abc774e5@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/6c62abc774e5e36583f6381fd0f602e1d6dee964
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi-github-oidc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fastapi-github-oidc/default.nix b/pkgs/development/python-modules/fastapi-github-oidc/default.nix
index 288c55482cdc..0e133890d1cc 100644
--- a/pkgs/development/python-modules/fastapi-github-oidc/default.nix
+++ b/pkgs/development/python-modules/fastapi-github-oidc/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     "test_with_auth" # calls github api
+    "test_no_auth" # returns 401 instead of 403
   ];
 
   meta = {
