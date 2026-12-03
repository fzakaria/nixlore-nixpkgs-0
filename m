From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.semchunk: 4.1.0 -> 4.1.1
Date: Thu, 03 Dec 2026 03:16:30 +0000
Message-ID: <596900.patch.6150ee50d19e@nixpkgs.nixlore.dev>
In-Reply-To: <596900@nixpkgs.nixlore.dev>
References: <596900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596900/commits/6150ee50d19e1e0cc776f20969cf46c9303274c9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/semchunk/default.nix          | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/semchunk/default.nix b/pkgs/development/python-modules/semchunk/default.nix
index af5ea515f458..0ded705996ae 100644
--- a/pkgs/development/python-modules/semchunk/default.nix
+++ b/pkgs/development/python-modules/semchunk/default.nix
@@ -1,21 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
   hatchling,
   tqdm,
 }:
 
 buildPythonPackage rec {
   pname = "semchunk";
-  version = "4.1.0";
+  version = "4.1.1";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "isaacus-dev";
-    repo = "semchunk";
-    tag = "v${version}";
-    hash = "sha256-jQQNb5E/EarsN9OwlF6l8huX06kM2EChfUYW+MM5uxA=";
+  # Upstream has no git tag for 4.1.1:
+  # https://github.com/isaacus-dev/semchunk/issues/26
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-8n3IVxag6VCaP5nHi5YcxHazEg7+cR7pqalQ7RvQ+Lo=";
   };
 
   build-system = [
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Fast, lightweight and easy-to-use Python library for splitting text into semantically meaningful chunks";
-    changelog = "https://github.com/isaacus-dev/semchunk/releases/tag/v${version}";
+    changelog = "https://github.com/isaacus-dev/semchunk/blob/main/CHANGELOG.md";
     homepage = "https://github.com/isaacus-dev/semchunk";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ booxter ];
