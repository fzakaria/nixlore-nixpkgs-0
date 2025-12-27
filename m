From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.duckdb: fix staging -> master merging
Date: Sat, 27 Dec 2025 17:42:59 +0000
Message-ID: <474604.patch.b60686252251@nixpkgs.nixlore.dev>
In-Reply-To: <474604@nixpkgs.nixlore.dev>
References: <474604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474604/commits/b6068625225184fd7f74f0583abc1bce84b43e98
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 077501d193e033badcbfd863e21e142590d13c0c)
---
 pkgs/development/python-modules/duckdb/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index 17b11e9e731c..030da79204f7 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -108,10 +108,8 @@ buildPythonPackage rec {
   ]
   ++ optional-dependencies.all;
 
-  pytestFlags = [ "--verbose" ];
-
   # test flags from .github/workflows/Python.yml
-  pytestFlagsArray = [ "--verbose" ];
+  pytestFlags = [ "--verbose" ];
   enabledTestPaths = if stdenv.hostPlatform.isDarwin then [ "tests/fast" ] else [ "tests" ];
 
   disabledTestPaths = [
