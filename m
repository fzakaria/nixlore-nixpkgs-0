From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.urllib3-future: migrate to finalAttrs
Date: Fri, 28 Aug 2026 21:14:01 +0000
Message-ID: <557514.patch.8bd621f5becb@nixpkgs.nixlore.dev>
In-Reply-To: <557514@nixpkgs.nixlore.dev>
References: <557514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557514/commits/8bd621f5becb8d4748e5ce6404861883efd08a45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/urllib3-future/default.nix          | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index e085ec6503eb..13bdfbb41990 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -23,7 +23,7 @@
   zstandard,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
   version = "2.24.905";
   pyproject = true;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-sdskb+LdOdLXavDlXJWmIJxLD698jcccGbToah3jLxA=";
   };
 
@@ -75,7 +75,7 @@ buildPythonPackage rec {
     tornado
     trustme
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pytestFlags = [
     "-Wignore::pytest.PytestRemovedIn10Warning"
@@ -87,10 +87,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/jawah/urllib3.future/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/jawah/urllib3.future/blob/${finalAttrs.src.tag}/CHANGES.rst";
     description = "Powerful HTTP 1.1, 2, and 3 client with both sync and async interfaces";
     homepage = "https://github.com/jawah/urllib3.future";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
