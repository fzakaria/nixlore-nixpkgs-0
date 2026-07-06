From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.filelock: 3.29.0 -> 3.29.5
Date: Mon, 06 Jul 2026 21:41:17 +0000
Message-ID: <539081.patch.b7511a628d08@nixpkgs.nixlore.dev>
In-Reply-To: <539081@nixpkgs.nixlore.dev>
References: <539081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539081/commits/b7511a628d08daeec0143a3c23cbbd58bdf96198
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tox-dev/filelock/releases/tag/3.29.1
https://github.com/tox-dev/filelock/releases/tag/3.29.2
https://github.com/tox-dev/filelock/releases/tag/3.29.3
https://github.com/tox-dev/filelock/releases/tag/3.29.4
https://github.com/tox-dev/filelock/releases/tag/3.29.5
---
 pkgs/development/python-modules/filelock/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 80810b707766..94ff66aa5620 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -10,16 +10,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "filelock";
-  version = "3.29.0";
+  version = "3.29.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "filelock";
-    tag = version;
-    hash = "sha256-efBEyjuCcLkHsfpG61eKN6ALk4QW4UMdNmD56rSgFLc=";
+    tag = finalAttrs.version;
+    hash = "sha256-rpkRk3SwpUWNdjyLCk6FMwNvEhHMSOKWnn096thkhWE=";
   };
 
   build-system = [
@@ -44,10 +44,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/tox-dev/py-filelock/releases/tag/${version}";
+    changelog = "https://github.com/tox-dev/filelock/releases/tag/${finalAttrs.version}";
     description = "Platform independent file lock for Python";
     homepage = "https://github.com/benediktschmitt/py-filelock";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
