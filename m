From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ttp-templates: 0.5.1 -> 0.5.8
Date: Wed, 10 Jun 2026 18:59:33 +0000
Message-ID: <530475.patch.449ac248c212@nixpkgs.nixlore.dev>
In-Reply-To: <530475@nixpkgs.nixlore.dev>
References: <530475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530475/commits/449ac248c212982a9c11230e0dc3fe270087abba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dmulyalin/ttp_templates/releases/tag/0.5.8
---
 .../development/python-modules/ttp-templates/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ttp-templates/default.nix b/pkgs/development/python-modules/ttp-templates/default.nix
index c0eef67aa1a9..e33faacb7975 100644
--- a/pkgs/development/python-modules/ttp-templates/default.nix
+++ b/pkgs/development/python-modules/ttp-templates/default.nix
@@ -3,22 +3,27 @@
   buildPythonPackage,
   fetchFromGitHub,
   poetry-core,
+  pydantic,
 }:
 
 buildPythonPackage rec {
   pname = "ttp-templates";
-  version = "0.5.1";
+  version = "0.5.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dmulyalin";
     repo = "ttp_templates";
     tag = version;
-    hash = "sha256-lGlg8AgP7VtwZm5xfpEzs1VJSbfBdYns/l4ROP0LtEQ=";
+    hash = "sha256-W6F0/CGm713HhCtgqv+tEDm5mlkx0JJRmnUc9j+Fnvs=";
   };
 
   nativeBuildInputs = [ poetry-core ];
 
+  dependencies = [
+    pydantic
+  ];
+
   postPatch = ''
     # Drop circular dependency on ttp
     sed -i '/ttp =/d' pyproject.toml
