From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simplesat: fix outdated subsitution
Date: Sat, 13 Sep 2025 23:01:54 +0000
Message-ID: <442763.patch.4484cd3b80f8@nixpkgs.nixlore.dev>
In-Reply-To: <442763@nixpkgs.nixlore.dev>
References: <442763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442763/commits/4484cd3b80f89baaec9f16c762bcdc97dede4426
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed upstream in https://github.com/enthought/sat-solver/commit/78ec1d8faf2a1b35a26a65c2779b80d71f4c7806
---
 pkgs/development/python-modules/simplesat/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/simplesat/default.nix b/pkgs/development/python-modules/simplesat/default.nix
index d325847f9ab0..80829fde3552 100644
--- a/pkgs/development/python-modules/simplesat/default.nix
+++ b/pkgs/development/python-modules/simplesat/default.nix
@@ -47,11 +47,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "simplesat" ];
 
-  preCheck = ''
-    substituteInPlace simplesat/tests/test_pool.py \
-      --replace-fail "assertRaisesRegexp" "assertRaisesRegex"
-  '';
-
   enabledTestPaths = [ "simplesat/tests" ];
 
   meta = with lib; {
