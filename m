From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.cltk: 1.5.0 -> 2.0.4
Date: Tue, 18 Nov 2025 13:14:09 +0000
Message-ID: <462893.patch.8a674462e035@nixpkgs.nixlore.dev>
In-Reply-To: <462893@nixpkgs.nixlore.dev>
References: <462893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462893/commits/8a674462e035cf801982402c65200dbf35b87433
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cltk/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/cltk/default.nix b/pkgs/development/python-modules/cltk/default.nix
index c1eda9c2af6a..398ed15ca387 100644
--- a/pkgs/development/python-modules/cltk/default.nix
+++ b/pkgs/development/python-modules/cltk/default.nix
@@ -21,6 +21,8 @@
   stanza,
   torch,
   tqdm,
+  colorama,
+  python-dotenv,
 
   # tests
   pytestCheckHook,
@@ -28,24 +30,16 @@
 }:
 buildPythonPackage rec {
   pname = "cltk";
-  version = "1.5.0";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cltk";
     repo = "cltk";
     tag = "v${version}";
-    hash = "sha256-aeWbfDVNn6DwW+KFh62n5RBgWp5uSWDv2RHmB27/xI4=";
+    hash = "sha256-tAomXxI6XsIAxQzPiUsT5t1CHrFDPkwyWtVuHXQCz2A=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "poetry>=1.1.13" poetry-core \
-      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api" \
-      --replace-fail 'scipy = "<1.13.0"' 'scipy = "^1"' \
-      --replace-fail 'boltons = "^21.0.0"' 'boltons = "^24.0.0"'
-  '';
-
   build-system = [ poetry-core ];
 
   pythonRelaxDeps = [
@@ -67,6 +61,8 @@ buildPythonPackage rec {
     stanza
     torch
     tqdm
+    colorama
+    python-dotenv
   ];
 
   nativeCheckInputs = [
