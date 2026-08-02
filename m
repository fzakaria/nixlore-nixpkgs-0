From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyfakefs: enable structuredAttrs, use finalAttrs
Date: Sun, 02 Aug 2026 14:25:49 +0000
Message-ID: <548434.patch.39dfd99e22bd@nixpkgs.nixlore.dev>
In-Reply-To: <548434@nixpkgs.nixlore.dev>
References: <548434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548434/commits/39dfd99e22bdec40a2ff970de82615d4e42b1a4a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfakefs/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyfakefs/default.nix b/pkgs/development/python-modules/pyfakefs/default.nix
index f4b5925a6914..16ae4ce87ead 100644
--- a/pkgs/development/python-modules/pyfakefs/default.nix
+++ b/pkgs/development/python-modules/pyfakefs/default.nix
@@ -16,13 +16,13 @@
   xlrd,
 }:
 let
-  self = buildPythonPackage rec {
+  self = buildPythonPackage (finalAttrs: {
     pname = "pyfakefs";
     version = "6.2.0";
     pyproject = true;
 
     src = fetchPypi {
-      inherit pname version;
+      inherit (finalAttrs) pname version;
       hash = "sha256-5Zo220R79QnOnJerPRUQwIzFGJXFMRMlpWCl5bXcGUA=";
     };
 
@@ -56,13 +56,15 @@ let
       ];
     });
 
+    __structuredAttrs = true;
+
     meta = {
       description = "Fake file system that mocks the Python file system modules";
       homepage = "https://pyfakefs.org/";
-      changelog = "https://github.com/jmcgeheeiv/pyfakefs/blob/v${version}/CHANGES.md";
+      changelog = "https://github.com/jmcgeheeiv/pyfakefs/blob/v${finalAttrs.version}/CHANGES.md";
       license = lib.licenses.asl20;
       maintainers = [ ];
     };
-  };
+  });
 in
 self
