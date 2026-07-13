From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.syrupy: 5.2.0 -> 5.5.3
Date: Mon, 13 Jul 2026 09:36:32 +0000
Message-ID: <541370.patch.8fc3e4184305@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/8fc3e41843057297bd375ff32482375e6592bd37
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/syrupy-project/syrupy/blob/v5.5.3/CHANGELOG.md
---
 pkgs/development/python-modules/syrupy/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index 84939fcf0ab4..08a2e69b4708 100644
--- a/pkgs/development/python-modules/syrupy/default.nix
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -5,7 +5,6 @@
   hatchling,
   hypothesis,
   pydantic,
-  pyprojectVersionPatchHook,
   pytest,
   pytest-xdist,
   invoke,
@@ -13,23 +12,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "syrupy";
-  version = "5.2.0";
+  version = "5.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "syrupy-project";
     repo = "syrupy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tivRKADRYyyNmNOOd0w2qTseA3t7TMwkAkQ/Kr6wp6U=";
+    hash = "sha256-aFwYJsDviI7j7xeEdtDGy0t4JCLMr/z57Gjl9mQo0SE=";
   };
 
   build-system = [ hatchling ];
 
-  nativeBuildInputs = [
-    # the commit updating the version happens only after tagging
-    pyprojectVersionPatchHook
-  ];
-
   buildInputs = [ pytest ];
 
   nativeCheckInputs = [
