From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] fixup! python3Packages.array-api-compat: 1.12 -> 1.13
Date: Sun, 08 Feb 2026 13:20:59 +0000
Message-ID: <488331.patch.770a12a631a5@nixpkgs.nixlore.dev>
In-Reply-To: <488331@nixpkgs.nixlore.dev>
References: <488331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488331/commits/770a12a631a51ca9164b8d39e4d0b8abc0a1b8cb
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/array-api-strict/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/array-api-strict/default.nix b/pkgs/development/python-modules/array-api-strict/default.nix
index 0fabcf0d2367..f7fca26c3938 100644
--- a/pkgs/development/python-modules/array-api-strict/default.nix
+++ b/pkgs/development/python-modules/array-api-strict/default.nix
@@ -38,6 +38,11 @@ buildPythonPackage rec {
     hypothesis
   ];
 
+  pytestFlags = [
+    # NumPy warning suppression and assertion utilities are deprecated.
+    "-Wignore::DeprecationWarning"
+  ];
+
   pythonImportsCheck = [ "array_api_strict" ];
 
   disabledTests = [
