From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cleanit: fix build
Date: Mon, 13 Jul 2026 12:25:15 +0000
Message-ID: <541428.patch.a823d0d8ac59@nixpkgs.nixlore.dev>
In-Reply-To: <541428@nixpkgs.nixlore.dev>
References: <541428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541428/commits/a823d0d8ac5905001acef97c4bbe4334ea788c8f
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relax the chardet dependency constraint for chardet 6.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/development/python-modules/cleanit/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cleanit/default.nix b/pkgs/development/python-modules/cleanit/default.nix
index 8e75a5d3c140..cd7845b5750c 100644
--- a/pkgs/development/python-modules/cleanit/default.nix
+++ b/pkgs/development/python-modules/cleanit/default.nix
@@ -43,10 +43,7 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  pythonRelaxDeps = [
-    "click"
-    "jsonschema"
-  ];
+  pythonRelaxDeps = [ "chardet" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
