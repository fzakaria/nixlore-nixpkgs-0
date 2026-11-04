From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.notobuilder: 0-unstable-2026-09-24 -> 0-unstable-2026-10-12
Date: Wed, 04 Nov 2026 10:40:29 +0000
Message-ID: <583135.patch.7e45432d603d@nixpkgs.nixlore.dev>
In-Reply-To: <583135@nixpkgs.nixlore.dev>
References: <583135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583135/commits/7e45432d603d764f390c9e08056efa4dbc1f26b9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/notobuilder/default.nix           | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/notobuilder/default.nix b/pkgs/development/python-modules/notobuilder/default.nix
index 8c0eb436c1d0..bd85cc15e1eb 100644
--- a/pkgs/development/python-modules/notobuilder/default.nix
+++ b/pkgs/development/python-modules/notobuilder/default.nix
@@ -16,19 +16,20 @@
   chevron,
   sh,
   font-v,
+  pyyaml,
   ninja,
 }:
 
 buildPythonPackage {
   pname = "notobuilder";
-  version = "0-unstable-2026-09-24";
+  version = "0-unstable-2026-10-12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notobuilder";
-    rev = "efda64ea4bdb249cfa69cad28d9cf2febfc7b0c8";
-    hash = "sha256-xAddENwuFPc3Yk0xqWZKbnUAdj3Ka7hoOl+YmYSh3XI=";
+    rev = "a5b5b0435705b4bdc30e291e827a7c11cc15bd1a";
+    hash = "sha256-jP2gxWzKCZAF4tnvb45dqsh1WpGVGfi5xOTH6zwzftY=";
   };
 
   postPatch = ''
@@ -55,9 +56,14 @@ buildPythonPackage {
     chevron
     sh
     font-v
+    pyyaml
   ]
   ++ gftools.optional-dependencies.qa;
 
+  pythonRelaxDeps = [
+    "chevron"
+  ];
+
   pythonImportsCheck = [
     "notobuilder"
     "notoqa"
