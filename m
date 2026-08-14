From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycep-parser: 0.7.0 -> 0.7.1
Date: Fri, 14 Aug 2026 12:04:05 +0000
Message-ID: <552632.patch.5fd8b23a4365@nixpkgs.nixlore.dev>
In-Reply-To: <552632@nixpkgs.nixlore.dev>
References: <552632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552632/commits/5fd8b23a4365bd7db0830272ec250451a739a4b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gruebel/pycep/blob/0.7.1/CHANGELOG.md
---
 pkgs/development/python-modules/pycep-parser/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pycep-parser/default.nix b/pkgs/development/python-modules/pycep-parser/default.nix
index 775fb4a3a335..77d8f1992614 100644
--- a/pkgs/development/python-modules/pycep-parser/default.nix
+++ b/pkgs/development/python-modules/pycep-parser/default.nix
@@ -13,22 +13,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycep-parser";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gruebel";
     repo = "pycep";
     tag = finalAttrs.version;
-    hash = "sha256-pEFgpLfGcJhUWfs/nG1r7GfIS045cfNh7MVQokluXmM=";
+    hash = "sha256-Z7OJWnVXINo4vdAVCm60l3TaoegKqaavG9pOsc+0NX4=";
   };
 
   build-system = [ uv-build ];
 
-  # We can't use pythonRelaxDeps to relax the build-system
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build~=0.9.0" "uv_build"
+      --replace-fail "uv-build~=0.12.0" "uv-build"
   '';
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
