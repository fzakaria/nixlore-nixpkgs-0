From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python314Packages.transaction: 5.0 -> 5.1
Date: Mon, 07 Sep 2026 23:30:24 +0000
Message-ID: <561084.patch.cecfb0de9ac0@nixpkgs.nixlore.dev>
In-Reply-To: <561084@nixpkgs.nixlore.dev>
References: <561084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561084/commits/cecfb0de9ac0cf8910d55a7e56a7f73cbf7e0d7d
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/transaction/compare/5.0...5.1

Changelog: https://github.com/zopefoundation/transaction/blob/5.1/CHANGES.rst
---
 pkgs/development/python-modules/transaction/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/transaction/default.nix b/pkgs/development/python-modules/transaction/default.nix
index 1e5177b27d23..d6f6d2b2730c 100644
--- a/pkgs/development/python-modules/transaction/default.nix
+++ b/pkgs/development/python-modules/transaction/default.nix
@@ -9,19 +9,19 @@
 
 buildPythonPackage rec {
   pname = "transaction";
-  version = "5.0";
+  version = "5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "transaction";
     tag = version;
-    hash = "sha256-8yvA2dvB69+EqsAa+hc93rgg6D64lcajl6JgFabhjwY=";
+    hash = "sha256-db6oEea+sIK9SN7fDP19qYgUgbeH9bv3vuQdssq78vo=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools<74" "setuptools"
+      --replace-fail "setuptools >= 78.1.1,< 81" "setuptools"
   '';
 
   build-system = [
