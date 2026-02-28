From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.logboth: migrate to finalAttrs
Date: Sat, 28 Feb 2026 07:07:45 +0000
Message-ID: <495115.patch.8c17fc4f2c43@nixpkgs.nixlore.dev>
In-Reply-To: <495115@nixpkgs.nixlore.dev>
References: <495115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495115/commits/8c17fc4f2c43712edde5e03eac01e17ac697da4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logboth/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/logboth/default.nix b/pkgs/development/python-modules/logboth/default.nix
index 7fc57bd08eb2..3bb9a7552a16 100644
--- a/pkgs/development/python-modules/logboth/default.nix
+++ b/pkgs/development/python-modules/logboth/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "logboth";
   version = "0.2.0";
   pyproject = true;
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   src = fetchFromGitLab {
     owner = "zehkira";
     repo = "logboth";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-R4FrZK8yxCZ5BFBFp/Fj/WyWa6+rIM6GHl3HZGgp5TI=";
   };
 
@@ -35,4 +35,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd0;
     maintainers = with lib.maintainers; [ aleksana ];
   };
-}
+})
