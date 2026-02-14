From: "octvs" <octvs@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papis: 0.14.1 -> 0.15.0
Date: Sat, 14 Feb 2026 12:00:50 +0000
Message-ID: <490365.patch.c07476ce4d41@nixpkgs.nixlore.dev>
In-Reply-To: <490365@nixpkgs.nixlore.dev>
References: <490365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490365/commits/c07476ce4d412beb2cb2c3fa29200c6c2eb5def1
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the patch taken from upstream between two releases.
---
 .../python-modules/papis/default.nix           | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index b4e0f5e341d2..f5309900eb5c 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
-  pythonAtLeast,
 
   # build-system
   hatchling,
@@ -51,22 +49,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "papis";
-  version = "0.14.1";
+  version = "0.15.0";
   pyproject = true;
 
-  patches = [
-    (fetchpatch2 {
-      name = "fix-support-new-click-in-papisrunner.patch";
-      url = "https://github.com/papis/papis/commit/0e3ffff4bd1b62cdf0a9fdc7f54d6a2e2ab90082.patch?full_index=1";
-      hash = "sha256-KUw5U5izTTWqXHzGWLibtqHWAsVxla6SA8x6SJ07/zU=";
-    })
-  ];
-
   src = fetchFromGitHub {
     owner = "papis";
     repo = "papis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V4YswLNYwfBYe/Td0PEeDG++ClZoF08yxXjUXuyppPI=";
+    hash = "sha256-G+ryUMBUEbGxUG+u2YwZbT04IAzOmajtIPXP12MaXsY=";
   };
 
   build-system = [ hatchling ];
@@ -129,6 +119,10 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     # Require network access
+    "test_add_folder_name_cli"
+    "test_add_link_cli"
+    "test_get_matching_importers_by_name"
+    "test_matching_importers_by_uri"
     "test_yaml_unicode_dump"
     # FileNotFoundError: Command not found: 'init'
     "test_git_cli"
