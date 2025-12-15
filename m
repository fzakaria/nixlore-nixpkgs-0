From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.arviz: 0.22.0 -> 0.23.0
Date: Mon, 15 Dec 2025 17:01:49 +0000
Message-ID: <471077.patch.5a3e70c9de28@nixpkgs.nixlore.dev>
In-Reply-To: <471077@nixpkgs.nixlore.dev>
References: <471077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471077/commits/5a3e70c9de28080019755d03ad4a497a655bc3a6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz/compare/v0.22.0...v0.23.0

Changelog: https://github.com/arviz-devs/arviz/blob/v0.23.0/CHANGELOG.md
---
 .../development/python-modules/arviz/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index 46a57f74f3e0..c77a786b2cdd 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -4,6 +4,9 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # nativeBuildInputs
+  writableTmpDirAsHomeHook,
+
   # build-system
   packaging,
   setuptools,
@@ -33,22 +36,28 @@
   #, pystan (not packaged)
   pytestCheckHook,
   torchvision,
-  writableTmpDirAsHomeHook,
   zarr,
 }:
 
 buildPythonPackage rec {
   pname = "arviz";
-  version = "0.22.0";
+  version = "0.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "arviz";
     tag = "v${version}";
-    hash = "sha256-ZzZZKEtpVy44119H+upU36VLriZjjwPz3gqgKrL+gRI=";
+    hash = "sha256-/Xz4hTKB1lh9cxHkVXAZY8NsZoqdadukI/V1/LRZu24=";
   };
 
+  nativeBuildInputs = [
+    # Arviz wants to write a stamp file to the homedir at import time.
+    # Without $HOME being writable, `pythonImportsCheck` fails.
+    # https://github.com/arviz-devs/arviz/commit/4db612908f588d89bb5bfb6b83a08ada3d54fd02
+    writableTmpDirAsHomeHook
+  ];
+
   build-system = [
     packaging
     setuptools
@@ -80,7 +89,6 @@ buildPythonPackage rec {
     # pystan (not packaged)
     pytestCheckHook
     torchvision
-    writableTmpDirAsHomeHook
     zarr
   ];
 
