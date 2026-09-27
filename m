From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.vfblib: 0.11.7 -> 0.12.2
Date: Sun, 27 Sep 2026 09:25:53 +0000
Message-ID: <567395.patch.93a1968667e6@nixpkgs.nixlore.dev>
In-Reply-To: <567395@nixpkgs.nixlore.dev>
References: <567395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567395/commits/93a1968667e677b2b159afd84c109724e8614178
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vfblib/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vfblib/default.nix b/pkgs/development/python-modules/vfblib/default.nix
index c2ec176fcfc6..046ee25a96a0 100644
--- a/pkgs/development/python-modules/vfblib/default.nix
+++ b/pkgs/development/python-modules/vfblib/default.nix
@@ -15,19 +15,19 @@
 
 buildPythonPackage rec {
   pname = "vfblib";
-  version = "0.11.7";
+  version = "0.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LucasFonts";
     repo = "vfbLib";
     tag = "v${version}";
-    hash = "sha256-q+k0C6bc81otH3PipbY3a54uZND9wuL5YBxbir3QszQ=";
+    hash = "sha256-QjGER9jlNc6sbbWGDrJ5Xa2qZLQgV9Pa3ENnOd4snuc=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.12.1,<0.13" "uv_build"
+      --replace-fail "uv_build>=0.12.23,<0.13" "uv_build"
   '';
 
   build-system = [
@@ -45,6 +45,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "ufonormalizer"
+    "fonttools"
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
