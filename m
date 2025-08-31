From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyglm: fix build
Date: Sun, 31 Aug 2025 11:42:32 +0000
Message-ID: <438868.patch.1dc34c19d771@nixpkgs.nixlore.dev>
In-Reply-To: <438868@nixpkgs.nixlore.dev>
References: <438868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438868/commits/1dc34c19d771ae8a0ccbae294f7afcfb60da408f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyglm/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyglm/default.nix b/pkgs/development/python-modules/pyglm/default.nix
index 41d7277b1ac2..20b4996ca679 100644
--- a/pkgs/development/python-modules/pyglm/default.nix
+++ b/pkgs/development/python-modules/pyglm/default.nix
@@ -23,7 +23,15 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  pythonImportsCheck = [ "glm" ];
+  # Having the source root in `sys.path` causes import issues
+  preCheck = ''
+    cd test
+  '';
+
+  pythonImportsCheck = [
+    "pyglm"
+    "glm"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/Zuzu-Typ/PyGLM";
