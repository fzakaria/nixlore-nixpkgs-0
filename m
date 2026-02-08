From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.banks: migrate to finalAttrs
Date: Sun, 08 Feb 2026 20:16:08 +0000
Message-ID: <488443.patch.63d3c57cf32e@nixpkgs.nixlore.dev>
In-Reply-To: <488443@nixpkgs.nixlore.dev>
References: <488443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488443/commits/63d3c57cf32ecfbced6e8d62a1c030e49e6c5bf4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/banks/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/banks/default.nix b/pkgs/development/python-modules/banks/default.nix
index 120e26ceda35..d4feaeaaf940 100644
--- a/pkgs/development/python-modules/banks/default.nix
+++ b/pkgs/development/python-modules/banks/default.nix
@@ -17,7 +17,7 @@
   redis,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "banks";
   version = "2.4.0";
   pyproject = true;
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "masci";
     repo = "banks";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rIN90R/olhBvOUlgh9KUV/1MxO814g561gTJam98Ny0=";
   };
 
@@ -54,15 +54,15 @@ buildPythonPackage rec {
     pytest-asyncio
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pythonImportsCheck = [ "banks" ];
 
   meta = {
     description = "Module that provides tools and functions to build prompts text and chat messages from generic blueprints";
     homepage = "https://github.com/masci/banks";
-    changelog = "https://github.com/masci/banks/releases/tag/${src.tag}";
+    changelog = "https://github.com/masci/banks/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
