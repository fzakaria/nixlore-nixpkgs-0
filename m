From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.trueskill: modernize
Date: Fri, 31 Jul 2026 15:27:27 +0000
Message-ID: <547799.patch.a3351d8b5c24@nixpkgs.nixlore.dev>
In-Reply-To: <547799@nixpkgs.nixlore.dev>
References: <547799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547799/commits/a3351d8b5c247127e631656c43102dfcf12c5755
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trueskill/default.nix            | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/trueskill/default.nix b/pkgs/development/python-modules/trueskill/default.nix
index 8703003b8b71..ce70d2543876 100644
--- a/pkgs/development/python-modules/trueskill/default.nix
+++ b/pkgs/development/python-modules/trueskill/default.nix
@@ -6,14 +6,17 @@
   six,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "trueskill";
   version = "0.4.5";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "1fv7g1szyjykja9mzax2w4js7jm2z7wwzgnr5dqrsdi84j6v8qlx";
+    pname = "trueskill";
+    inherit (finalAttrs) version;
+    hash = "sha256-nWK0jSQoNp1xK9m+z/n5osqjJeGiq1+TktNL/3V4Z7s=";
   };
 
   build-system = [ setuptools ];
@@ -23,10 +26,12 @@ buildPythonPackage rec {
   # Can't build distribute, see https://github.com/NixOS/nixpkgs/pull/49340
   doCheck = false;
 
+  pythonImportsCheck = [ "trueskill" ];
+
   meta = {
     description = "Video game rating system";
     homepage = "https://trueskill.org";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ eadwu ];
   };
-}
+})
