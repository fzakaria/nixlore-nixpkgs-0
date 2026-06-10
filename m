From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ttp-templates: migrate to finalAttrs
Date: Wed, 10 Jun 2026 18:59:34 +0000
Message-ID: <530475.patch.dfb87c049e1c@nixpkgs.nixlore.dev>
In-Reply-To: <530475@nixpkgs.nixlore.dev>
References: <530475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530475/commits/dfb87c049e1c2b15e6a6622db4b0195f4c041331
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ttp-templates/default.nix         | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ttp-templates/default.nix b/pkgs/development/python-modules/ttp-templates/default.nix
index e33faacb7975..f6818c7e6a73 100644
--- a/pkgs/development/python-modules/ttp-templates/default.nix
+++ b/pkgs/development/python-modules/ttp-templates/default.nix
@@ -6,7 +6,7 @@
   pydantic,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ttp-templates";
   version = "0.5.8";
   pyproject = true;
@@ -14,15 +14,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "dmulyalin";
     repo = "ttp_templates";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-W6F0/CGm713HhCtgqv+tEDm5mlkx0JJRmnUc9j+Fnvs=";
   };
 
   nativeBuildInputs = [ poetry-core ];
 
-  dependencies = [
-    pydantic
-  ];
+  dependencies = [ pydantic ];
 
   postPatch = ''
     # Drop circular dependency on ttp
@@ -35,8 +33,8 @@ buildPythonPackage rec {
   meta = {
     description = "Template Text Parser Templates collections";
     homepage = "https://github.com/dmulyalin/ttp_templates";
-    changelog = "https://github.com/dmulyalin/ttp_templates/releases/tag/${version}";
+    changelog = "https://github.com/dmulyalin/ttp_templates/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
