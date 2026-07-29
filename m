From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pluralizer: fix version in pyproject.toml
Date: Wed, 29 Jul 2026 11:50:52 +0000
Message-ID: <547065.patch.01c6a50c4b5e@nixpkgs.nixlore.dev>
In-Reply-To: <547065@nixpkgs.nixlore.dev>
References: <547065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547065/commits/01c6a50c4b5ec31c178f54a10c28813c6f8964a7
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #547047
---
 pkgs/development/python-modules/pluralizer/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pluralizer/default.nix b/pkgs/development/python-modules/pluralizer/default.nix
index b798c810ac7e..bdb64788b2bc 100644
--- a/pkgs/development/python-modules/pluralizer/default.nix
+++ b/pkgs/development/python-modules/pluralizer/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   hatchling,
   pytestCheckHook,
+  pyprojectVersionPatchHook,
 }:
 
 buildPythonPackage rec {
@@ -20,6 +21,8 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pluralizer" ];
