From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.py-ocsf-models: migrate to finalAttrs
Date: Thu, 19 Feb 2026 07:32:02 +0000
Message-ID: <491999.patch.ab2b7731f29d@nixpkgs.nixlore.dev>
In-Reply-To: <491999@nixpkgs.nixlore.dev>
References: <491999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491999/commits/ab2b7731f29d725af8afc8de38b7bc07cc0491c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/py-ocsf-models/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/py-ocsf-models/default.nix b/pkgs/development/python-modules/py-ocsf-models/default.nix
index c174da86b7a2..43c17483b57f 100644
--- a/pkgs/development/python-modules/py-ocsf-models/default.nix
+++ b/pkgs/development/python-modules/py-ocsf-models/default.nix
@@ -9,7 +9,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "py-ocsf-models";
   version = "0.8.1";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "py-ocsf-models";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Wtls4Ei1160hxvZjdyH0rJCQWEN/CwpxfllwgGTzMog=";
   };
 
@@ -41,8 +41,8 @@ buildPythonPackage rec {
   meta = {
     description = "OCSF models in Python using Pydantic";
     homepage = "https://github.com/prowler-cloud/py-ocsf-models";
-    changelog = "https://github.com/prowler-cloud/py-ocsf-models/releases/tag/${src.tag}";
+    changelog = "https://github.com/prowler-cloud/py-ocsf-models/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
