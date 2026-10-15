From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytenable: 26.8.1 -> 26.10.1
Date: Thu, 15 Oct 2026 07:29:51 +0000
Message-ID: <574320.patch.4d8c651f768f@nixpkgs.nixlore.dev>
In-Reply-To: <574320@nixpkgs.nixlore.dev>
References: <574320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574320/commits/4d8c651f768f5e3456829cf36971bff7cca27006
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tenable/pyTenable/releases/tag/v26.10.1
---
 pkgs/development/python-modules/pytenable/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
index 6a43e922c8af..064c7a9ebb28 100644
--- a/pkgs/development/python-modules/pytenable/default.nix
+++ b/pkgs/development/python-modules/pytenable/default.nix
@@ -29,22 +29,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytenable";
-  version = "26.8.1";
+  version = "26.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tenable";
     repo = "pyTenable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KRZbrJgIxdNAnlmP7Ww/JasoDJqJZkBkd0qXm9gfXp4=";
+    hash = "sha256-tomPmKljJiZ1Zop4HOXS1zCYBApGlNI6U4rdk6L/Plg=";
   };
 
-  postPatch = ''
-    # pytest 9 rejects marks on fixtures, where they never had any effect
-    substituteInPlace tests/sc/conftest.py \
-      --replace-fail "@pytest.mark.filterwarnings('ignore::DeprecationWarning')" ""
-  '';
-
   build-system = [ setuptools ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
