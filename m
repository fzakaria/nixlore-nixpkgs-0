From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.countryinfo: fix build
Date: Wed, 29 Jul 2026 11:02:28 +0000
Message-ID: <547052.patch.553c10d69cd7@nixpkgs.nixlore.dev>
In-Reply-To: <547052@nixpkgs.nixlore.dev>
References: <547052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547052/commits/553c10d69cd7ed17499aae6c450d6668d8867c06
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/countryinfo/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/countryinfo/default.nix b/pkgs/development/python-modules/countryinfo/default.nix
index 40d190b2003a..6fd60d242d3c 100644
--- a/pkgs/development/python-modules/countryinfo/default.nix
+++ b/pkgs/development/python-modules/countryinfo/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   poetry-core,
   pydantic,
+  pyprojectVersionPatchHook,
   pytestCheckHook,
   typer,
 }:
@@ -29,6 +30,8 @@ buildPythonPackage (finalAttrs: {
     typer
   ];
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   pythonImportsCheck = [ "countryinfo" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
