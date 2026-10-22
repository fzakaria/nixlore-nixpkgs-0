From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.aiovlc: 0.7.0 -> 0.8.0
Date: Thu, 22 Oct 2026 11:20:58 +0000
Message-ID: <577289.patch.3d11b0f32d39@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/3d11b0f32d39eba0edc15d27be9b4b7ab085b5fb
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MartinHjelmare/aiovlc/blob/v0.8.0/CHANGELOG.md
---
 pkgs/development/python-modules/aiovlc/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiovlc/default.nix b/pkgs/development/python-modules/aiovlc/default.nix
index 87802bbc7856..dbed6accfc0c 100644
--- a/pkgs/development/python-modules/aiovlc/default.nix
+++ b/pkgs/development/python-modules/aiovlc/default.nix
@@ -7,19 +7,20 @@
   pytest-timeout,
   pytestCheckHook,
   setuptools,
+  sybil,
   typer,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovlc";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MartinHjelmare";
     repo = "aiovlc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PA8meWB0LOZX503+GVep03GiUh65MsLI+C6Fe9Iz6nc=";
+    hash = "sha256-/mKlxkzPdGW7kRS4Lgo6s0z2ADQy5BlTMpaPNrUckJk=";
   };
 
   build-system = [ setuptools ];
@@ -33,6 +34,7 @@ buildPythonPackage (finalAttrs: {
     pytest-cov-stub
     pytest-timeout
     pytestCheckHook
+    sybil
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
