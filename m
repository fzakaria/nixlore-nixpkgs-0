From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aggregate6: 1.0.14 -> 1.0.15
Date: Sat, 25 Apr 2026 16:26:43 +0000
Message-ID: <513398.patch.26fe49648c7d@nixpkgs.nixlore.dev>
In-Reply-To: <513398@nixpkgs.nixlore.dev>
References: <513398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513398/commits/26fe49648c7df7e6217e47d71bd8387f72bd75bb
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/job/aggregate6/compare/1.0.14...1.0.15
---
 .../python-modules/aggregate6/default.nix         | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/aggregate6/default.nix b/pkgs/development/python-modules/aggregate6/default.nix
index bf625f816d92..dd489d313f81 100644
--- a/pkgs/development/python-modules/aggregate6/default.nix
+++ b/pkgs/development/python-modules/aggregate6/default.nix
@@ -3,33 +3,26 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  py-radix-sr,
+  py-radix,
   versionCheckHook,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "aggregate6";
-  version = "1.0.14";
+  version = "1.0.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "job";
     repo = "aggregate6";
     rev = version;
-    hash = "sha256-sF5F4AIIQuMTuWE3zoBE1akJX9QSmAaRp1qgoHzSJMo=";
+    hash = "sha256-GXIZ2aNZUeiVkhmo2jdwIEk9jL/in2KuuKgi//TQGq0=";
   };
 
-  # py-radix-sr is a fork, with fixes
-  # NOTE: it should be worth switching to py-radix again in the future as there
-  #       is still development sadly currently without a new release.
-  postPatch = ''
-    substituteInPlace setup.py --replace-fail 'py-radix==0.10.0' 'py-radix-sr'
-  '';
-
   build-system = [ setuptools ];
 
-  dependencies = [ py-radix-sr ];
+  dependencies = [ py-radix ];
 
   nativeCheckInputs = [
     pytestCheckHook
