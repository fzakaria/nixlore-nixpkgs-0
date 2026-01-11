From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nestedtext: modernize
Date: Sun, 11 Jan 2026 11:03:54 +0000
Message-ID: <478985.patch.896bf2c41142@nixpkgs.nixlore.dev>
In-Reply-To: <478985@nixpkgs.nixlore.dev>
References: <478985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478985/commits/896bf2c4114221720905a4cd7c5d6f5514edf6e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nestedtext/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/nestedtext/default.nix b/pkgs/development/python-modules/nestedtext/default.nix
index 923754fe84c2..bb03fce84796 100644
--- a/pkgs/development/python-modules/nestedtext/default.nix
+++ b/pkgs/development/python-modules/nestedtext/default.nix
@@ -12,21 +12,21 @@
   voluptuous,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "nestedtext";
   version = "3.8";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KenKundert";
     repo = "nestedtext";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-eg5Q11dl9ikGpNYx2Sd47MBPC9S4W2M6PpehFpowzdk=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [ inform ];
+  dependencies = [ inform ];
 
   nativeCheckInputs = [
     docopt
@@ -69,8 +69,8 @@ buildPythonPackage rec {
       non-programmers.
     '';
     homepage = "https://nestedtext.org";
-    changelog = "https://github.com/KenKundert/nestedtext/blob/v${version}/doc/releases.rst";
+    changelog = "https://github.com/KenKundert/nestedtext/blob/${finalAttrs.src.tag}/doc/releases.rst";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jeremyschlatter ];
   };
-}
+})
