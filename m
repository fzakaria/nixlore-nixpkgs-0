From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.simplesqlite: modernize build structure
Date: Mon, 02 Nov 2026 22:07:00 +0000
Message-ID: <582430.patch.2870f42663af@nixpkgs.nixlore.dev>
In-Reply-To: <582430@nixpkgs.nixlore.dev>
References: <582430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582430/commits/2870f42663af248ae736733fd910c3a5aec79f18
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simplesqlite/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/simplesqlite/default.nix b/pkgs/development/python-modules/simplesqlite/default.nix
index 49a11e1a7b64..e82bf5233416 100644
--- a/pkgs/development/python-modules/simplesqlite/default.nix
+++ b/pkgs/development/python-modules/simplesqlite/default.nix
@@ -12,7 +12,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "SimpleSQLite";
   version = "1.5.4";
   pyproject = true;
@@ -20,13 +20,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "thombashi";
     repo = "SimpleSQLite";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-PObyZmmECxp6keRymYFGi4Uf07yNHu6rUIqSrRx2bPE=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dataproperty
     mbstrdecoder
     pathvalidate
@@ -44,4 +44,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ henrirosten ];
   };
-}
+})
