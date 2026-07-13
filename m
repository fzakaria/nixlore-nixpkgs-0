From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.roman-numerals: ignore pytest10 deprecations
Date: Mon, 13 Jul 2026 09:36:11 +0000
Message-ID: <541370.patch.32d47ec38b19@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/32d47ec38b194b32d26dfef4a7cc84be53d60f16
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/roman-numerals/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/roman-numerals/default.nix b/pkgs/development/python-modules/roman-numerals/default.nix
index 0360ef4b7909..c16b1d37c17f 100644
--- a/pkgs/development/python-modules/roman-numerals/default.nix
+++ b/pkgs/development/python-modules/roman-numerals/default.nix
@@ -24,6 +24,10 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pytestFlags = [
+    "-Wignore::pytest.PytestRemovedIn10Warning"
+  ];
+
   pythonImportsCheck = [ "roman_numerals" ];
 
   meta = {
