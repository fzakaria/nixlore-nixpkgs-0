From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.parse: 1.20.2 -> 1.22.1
Date: Tue, 18 Aug 2026 19:11:27 +0000
Message-ID: <554025.patch.e8e908070416@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/e8e9080704167686bc8467d59575241c5effb015
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/r1chardj0n3s/parse/releases/tag/v1.22.1
---
 .../python-modules/parse/default.nix          | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/parse/default.nix b/pkgs/development/python-modules/parse/default.nix
index cb7d2f19b10b..de81338ceece 100644
--- a/pkgs/development/python-modules/parse/default.nix
+++ b/pkgs/development/python-modules/parse/default.nix
@@ -3,32 +3,38 @@
   fetchFromGitHub,
   buildPythonPackage,
   setuptools,
+  pytest-cov-stub,
   pytestCheckHook,
+  typing-extensions,
 }:
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "parse";
-  version = "1.20.2";
+  version = "1.22.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "r1chardj0n3s";
     repo = "parse";
-    tag = version;
-    hash = "sha256-i/H3E/Z8vqt2jLS8BaVHJuD2Fbi7TP7EeOjXAJ16bWg=";
+    tag = finalAttrs.version;
+    hash = "sha256-fV05sCgaLl4m1wMkKRUQGhKws+cuUZtpNRICa5Pqbxo=";
   };
 
-  postPatch = ''
-    rm .pytest.ini
-  '';
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [ setuptools ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+    typing-extensions
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "parse" ];
 
   meta = {
-    homepage = "https://github.com/r1chardj0n3s/parse";
     description = "parse() is the opposite of format()";
+    homepage = "https://github.com/r1chardj0n3s/parse";
+    changelog = "https://github.com/r1chardj0n3s/parse/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.bsdOriginal;
     maintainers = with lib.maintainers; [ alunduil ];
   };
-}
+})
