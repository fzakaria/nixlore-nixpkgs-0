From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Pacakges.coqpit-config: modernize
Date: Sun, 11 Jan 2026 10:32:03 +0000
Message-ID: <478979.patch.703b789fa6f5@nixpkgs.nixlore.dev>
In-Reply-To: <478979@nixpkgs.nixlore.dev>
References: <478979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478979/commits/703b789fa6f52d6735ec72b778e826a29fd5340a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coqpit/default.nix          | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/coqpit/default.nix b/pkgs/development/python-modules/coqpit/default.nix
index 4f011689d1ea..24a17b741dd9 100644
--- a/pkgs/development/python-modules/coqpit/default.nix
+++ b/pkgs/development/python-modules/coqpit/default.nix
@@ -8,27 +8,23 @@
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "coqpit-config";
   version = "0.2.3";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "idiap";
     repo = "coqui-ai-coqpit";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-WXzKXFnSGgt3aHY5yqPgNKd3ukJD7wZVNGddj981cDY=";
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  build-system = [ hatchling ];
 
-  nativeBuildInputs = [
-    hatchling
-  ];
+  dependencies = [ typing-extensions ];
 
-  propagatedBuildInputs = [
-    typing-extensions
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [
     "coqpit"
@@ -49,4 +45,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     teams = [ lib.teams.tts ];
   };
-}
+})
