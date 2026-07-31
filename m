From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.text-unidecode: migrate to pyproject
Date: Fri, 31 Jul 2026 14:18:27 +0000
Message-ID: <547773.patch.005c0bc70e52@nixpkgs.nixlore.dev>
In-Reply-To: <547773@nixpkgs.nixlore.dev>
References: <547773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547773/commits/005c0bc70e52c7adde5694397cc61665fc19811e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/text-unidecode/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/text-unidecode/default.nix b/pkgs/development/python-modules/text-unidecode/default.nix
index b2dd0c3f8376..ec1eb34618b6 100644
--- a/pkgs/development/python-modules/text-unidecode/default.nix
+++ b/pkgs/development/python-modules/text-unidecode/default.nix
@@ -2,19 +2,22 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pytest,
 }:
 
 buildPythonPackage rec {
   pname = "text-unidecode";
   version = "1.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-utZgO7FNJ5GTEHcUsoi+IGysVl36SapbEFKU3VxKq5M=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytest ];
 
   checkPhase = ''
