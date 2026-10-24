From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dataclass-csv: migrate to finalAttrs
Date: Sat, 24 Oct 2026 10:12:18 +0000
Message-ID: <578256.patch.12f1ee991d5a@nixpkgs.nixlore.dev>
In-Reply-To: <578256@nixpkgs.nixlore.dev>
References: <578256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578256/commits/12f1ee991d5a839a7c1a3025755961e97eea98a4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/dataclass-csv/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dataclass-csv/default.nix b/pkgs/development/python-modules/dataclass-csv/default.nix
index b604664e9a1d..a070f9b0e20c 100644
--- a/pkgs/development/python-modules/dataclass-csv/default.nix
+++ b/pkgs/development/python-modules/dataclass-csv/default.nix
@@ -6,7 +6,8 @@
   pyprojectVersionPatchHook,
   pytestCheckHook,
 }:
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "dataclass-csv";
   version = "1.4.1";
   pyproject = true;
@@ -14,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "dfurtado";
     repo = "dataclass-csv";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-hDnuPg5xniybR2J91KnJxSlOI+dWzUPQJtYKfqsNCvw=";
   };
 
@@ -29,8 +30,8 @@ buildPythonPackage rec {
   meta = {
     description = "Map CSV data into dataclasses";
     homepage = "https://github.com/dfurtado/dataclass-csv";
-    changelog = "https://github.com/dfurtado/dataclass-csv/releases/tag/${version}";
+    changelog = "https://github.com/dfurtado/dataclass-csv/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ theobori ];
   };
-}
+})
