From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.batchspawner: cleanup, fix on darwin
Date: Sun, 03 May 2026 18:40:04 +0000
Message-ID: <516186.patch.b8b52d6c7390@nixpkgs.nixlore.dev>
In-Reply-To: <516186@nixpkgs.nixlore.dev>
References: <516186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516186/commits/b8b52d6c73904738672dbf43b3cec08e4e1ea270
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/batchspawner/default.nix           | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/batchspawner/default.nix b/pkgs/development/python-modules/batchspawner/default.nix
index a2b8d7cae909..d580f493c553 100644
--- a/pkgs/development/python-modules/batchspawner/default.nix
+++ b/pkgs/development/python-modules/batchspawner/default.nix
@@ -16,15 +16,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "batchspawner";
   version = "1.3.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jupyterhub";
     repo = "batchspawner";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Z7kB8b7s11wokTachLI/N+bdUV+FfCRTemL1KYQpzio=";
   };
 
@@ -54,12 +55,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "batchspawner" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Spawner for Jupyterhub to spawn notebooks using batch resource managers";
     mainProgram = "batchspawner-singleuser";
     homepage = "https://github.com/jupyterhub/batchspawner";
-    changelog = "https://github.com/jupyterhub/batchspawner/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/jupyterhub/batchspawner/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
