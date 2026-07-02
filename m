From: "Robert Roos" <rroos@highvolteng.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkdocs-build-plantml: 1.11.0 -> 2.1.0
Date: Thu, 02 Jul 2026 09:54:43 +0000
Message-ID: <537756.patch.1a89183e7e0a@nixpkgs.nixlore.dev>
In-Reply-To: <537756@nixpkgs.nixlore.dev>
References: <537756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537756/commits/1a89183e7e0a1429739b7bb1844ad6e4f7445b50
X-GitHub-Login: RobertoRoos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-build-plantuml/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-build-plantuml/default.nix b/pkgs/development/python-modules/mkdocs-build-plantuml/default.nix
index 45f3fbbb767c..d8a10c559648 100644
--- a/pkgs/development/python-modules/mkdocs-build-plantuml/default.nix
+++ b/pkgs/development/python-modules/mkdocs-build-plantuml/default.nix
@@ -10,20 +10,20 @@
 
 buildPythonPackage rec {
   pname = "mkdocs-build-plantuml";
-  version = "1.11.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "christo-ph";
     repo = "mkdocs_build_plantuml";
     tag = version;
-    hash = "sha256-cbyxvWBIV+v81m+xGZZsUypkM1uuj4ADMUrAYlc/XBI=";
+    hash = "sha256-KTtZXeMZwbrx1M6Keu9BzT3GmarsVx9kEmn63rwHatI=";
   };
 
   # There's only one substitution, no patch is needed.
   postPatch = ''
     substituteInPlace mkdocs_build_plantuml_plugin/plantuml.py \
-      --replace-fail '/usr/local/bin/plantuml' '${lib.getExe pkgs.plantuml}'
+      --replace-fail "shutil.which('plantuml') or 'plantuml'" "'${lib.getExe pkgs.plantuml}'"
   '';
 
   build-system = [ setuptools ];
