From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-ly: 0.9.9 -> 0.9.10
Date: Thu, 02 Apr 2026 00:56:07 +0000
Message-ID: <505871.patch.18c2db3f1e0e@nixpkgs.nixlore.dev>
In-Reply-To: <505871@nixpkgs.nixlore.dev>
References: <505871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505871/commits/18c2db3f1e0e38df36abe65bb5e7b5cf653d148e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ly/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-ly/default.nix b/pkgs/development/python-modules/python-ly/default.nix
index 9ba70ff6d9e9..8db4aa8b47d5 100644
--- a/pkgs/development/python-modules/python-ly/default.nix
+++ b/pkgs/development/python-modules/python-ly/default.nix
@@ -10,22 +10,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-ly";
-  version = "0.9.9";
+  version = "0.9.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frescobaldi";
     repo = "python-ly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CMMssU+qoHbhdny0sgpoYQas4ySPVHnu7GPnSthuMuE=";
+    hash = "sha256-diLg1rU+SmCutW1WJQtMJvpipU+k8GluvAqFfcv1GS4=";
   };
 
   pythonImportsCheck = [ "ly" ];
 
   build-system = [ hatchling ];
 
-  # Tests seem to be broken ATM: https://github.com/wbsoft/python-ly/issues/70
-  doCheck = false;
   nativeCheckInputs = [
     lxml
     pytestCheckHook
@@ -48,7 +46,7 @@ buildPythonPackage (finalAttrs: {
       the GNU music typesetter [LilyPond](https://lilypond.org).
     '';
     homepage = "https://pypi.org/project/python-ly";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ yiyu ];
     mainProgram = "ly";
   };
