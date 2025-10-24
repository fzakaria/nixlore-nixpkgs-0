From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ufmt: fix cli tests by fetching upstream patch
Date: Fri, 24 Oct 2025 18:34:27 +0000
Message-ID: <455323.patch.8904efe3ce69@nixpkgs.nixlore.dev>
In-Reply-To: <455323@nixpkgs.nixlore.dev>
References: <455323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455323/commits/8904efe3ce69d05b0464a34e735da7719ee32343
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/omnilib/ufmt/issues/260
---
 .../development/python-modules/ufmt/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ufmt/default.nix b/pkgs/development/python-modules/ufmt/default.nix
index 2b1e370f697d..7537b44f8d60 100644
--- a/pkgs/development/python-modules/ufmt/default.nix
+++ b/pkgs/development/python-modules/ufmt/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
 
   # build-system
   flit-core,
@@ -37,12 +38,16 @@ buildPythonPackage rec {
     hash = "sha256-oEvvXUju7qne3pCwnrckplMs0kBJavB669qieXJZPKw=";
   };
 
-  # Broken since click was updated to 8.2.1 in https://github.com/NixOS/nixpkgs/pull/448189
-  # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
-  postPatch = ''
-    substituteInPlace ufmt/tests/__init__.py \
-      --replace-fail "from .cli import CliTest" ""
-  '';
+  patches = [
+    # Fix click 8.2.x incompatibility
+    # TypeError: CliRunner.__init__() got an unexpected keyword argument 'mix_stderr'
+    # https://github.com/omnilib/ufmt/pull/260
+    (fetchpatch2 {
+      name = "fix-click-incompatibility.patch";
+      url = "https://github.com/omnilib/ufmt/pull/260/commits/7980d7cd0a29fbd287e10d939248ef7c9d38a660.patch";
+      hash = "sha256-97/jQVGCC+PXk8uxyF/M7XlLuVqJ5SgQZd/MXkaiO70=";
+    })
+  ];
 
   build-system = [ flit-core ];
 
