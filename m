From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.pylint-plugin-utils: modernize
Date: Wed, 07 Oct 2026 18:12:05 +0000
Message-ID: <571450.patch.dffee86308cf@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/dffee86308cf33d4f84e41a0cfd56bb28c6e51fc
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pylint-plugin-utils/default.nix              | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pylint-plugin-utils/default.nix b/pkgs/development/python-modules/pylint-plugin-utils/default.nix
index 43b21143b5cb..8e1dbf9f4a38 100644
--- a/pkgs/development/python-modules/pylint-plugin-utils/default.nix
+++ b/pkgs/development/python-modules/pylint-plugin-utils/default.nix
@@ -8,7 +8,7 @@
   toml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pylint-plugin-utils";
   version = "0.9.0";
   pyproject = true;
@@ -16,16 +16,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "pylint-plugin-utils";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-8C6vJDu60uSb6G0kvwiO0RAY9dU0yf955mAJAKhIkaQ=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
-    pylint
-    toml
-  ];
+  buildInputs = [ pylint ];
+
+  dependencies = [ toml ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -34,7 +33,8 @@ buildPythonPackage rec {
   meta = {
     description = "Utilities and helpers for writing Pylint plugins";
     homepage = "https://github.com/PyCQA/pylint-plugin-utils";
+    changelog = "https://github.com/pylint-dev/pylint-plugin-utils/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ kamadorueda ];
   };
-}
+})
