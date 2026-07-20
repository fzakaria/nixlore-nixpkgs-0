From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inline-snapshot: 0.34.2 -> 0.36.0
Date: Mon, 20 Jul 2026 04:09:02 +0000
Message-ID: <543695.patch.fa7a850096ad@nixpkgs.nixlore.dev>
In-Reply-To: <543695@nixpkgs.nixlore.dev>
References: <543695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543695/commits/fa7a850096ada6a755b67316f2fa3702feb3c5ef
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/inline-snapshot/default.nix   | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index 4997f6756729..1dc55348d242 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -19,16 +19,16 @@
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "inline-snapshot";
-  version = "0.34.2";
+  version = "0.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "15r10nk";
     repo = "inline-snapshot";
-    tag = version;
-    hash = "sha256-4Uvc925/6RxJRHjP3SZaB7T+gqky5KlL9agHy/14Jd0=";
+    tag = finalAttrs.version;
+    hash = "sha256-Hj32iqjRqODTerDE47dKe7ic+BZndGmWcpxFQEpt5to=";
   };
 
   build-system = [ hatchling ];
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     pytest-xdist
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   optional-dependencies = {
     black = [ black ];
@@ -63,7 +63,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "inline_snapshot" ];
 
   disabledTestPaths = [
-    # Tests don't play nice with pytest-xdist
+    # Tests invoke pyright as a Python module, but nixpkgs packages it as a standalone executable.
     "tests/test_typing.py"
     # Sensitive to formatter versions
     "tests/test_docs.py"
@@ -72,8 +72,8 @@ buildPythonPackage rec {
   meta = {
     description = "Create and update inline snapshots in Python tests";
     homepage = "https://github.com/15r10nk/inline-snapshot/";
-    changelog = "https://github.com/15r10nk/inline-snapshot/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/15r10nk/inline-snapshot/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
