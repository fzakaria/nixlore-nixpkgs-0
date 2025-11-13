From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aimodernfroms: allow local networking on darwin
Date: Thu, 13 Nov 2025 03:23:25 +0000
Message-ID: <461133.patch.07e7f6f517ff@nixpkgs.nixlore.dev>
In-Reply-To: <461133@nixpkgs.nixlore.dev>
References: <461133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461133/commits/07e7f6f517ff74ecbf56b2b262f37229c93ca8ba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the test suite.
---
 pkgs/development/python-modules/aiomodernforms/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiomodernforms/default.nix b/pkgs/development/python-modules/aiomodernforms/default.nix
index 1654ae5a92f3..bd3f05b94273 100644
--- a/pkgs/development/python-modules/aiomodernforms/default.nix
+++ b/pkgs/development/python-modules/aiomodernforms/default.nix
@@ -53,6 +53,8 @@ buildPythonPackage rec {
     "test_empty_response"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "aiomodernforms" ];
 
   meta = with lib; {
