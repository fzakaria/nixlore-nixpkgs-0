From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.dissononce: modernize
Date: Sun, 30 Aug 2026 12:42:28 +0000
Message-ID: <558009.patch.1036adb068cc@nixpkgs.nixlore.dev>
In-Reply-To: <558009@nixpkgs.nixlore.dev>
References: <558009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558009/commits/1036adb068cc3df1971c86464c4fa1ab93cdce5c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dissononce/default.nix            | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dissononce/default.nix b/pkgs/development/python-modules/dissononce/default.nix
index 65426aa0eedf..66ecae426565 100644
--- a/pkgs/development/python-modules/dissononce/default.nix
+++ b/pkgs/development/python-modules/dissononce/default.nix
@@ -8,16 +8,18 @@
   transitions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "dissononce";
   version = "0.34.3";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tgalal";
     repo = "dissononce";
-    rev = version;
-    sha256 = "0hn64qfr0d5npmza6rjyxwwp12k2z2y1ma40zpl104ghac6g3mbs";
+    tag = finalAttrs.version;
+    hash = "sha256-etXxDFPwERDo/YCoGrz4YopwOe9eZqN+vbY0kB0mxkI=";
   };
 
   build-system = [ setuptools ];
@@ -32,9 +34,11 @@ buildPythonPackage rec {
     transitions
   ];
 
+  pythonImportsCheck = [ "dissononce" ];
+
   meta = {
     homepage = "https://pypi.org/project/dissononce/";
     license = lib.licenses.mit;
     description = "Python implementation for Noise Protocol Framework";
   };
-}
+})
