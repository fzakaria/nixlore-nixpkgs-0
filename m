From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.swh-export: 1.8.0 -> 1.11.7
Date: Tue, 26 May 2026 21:28:04 +0000
Message-ID: <524599.patch.dc298e4be03b@nixpkgs.nixlore.dev>
In-Reply-To: <524599@nixpkgs.nixlore.dev>
References: <524599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524599/commits/dc298e4be03b3a291b0910881e50a7f8d6ef337e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/swh-export/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swh-export/default.nix b/pkgs/development/python-modules/swh-export/default.nix
index cc2c61e32a75..0b6890e4447f 100644
--- a/pkgs/development/python-modules/swh-export/default.nix
+++ b/pkgs/development/python-modules/swh-export/default.nix
@@ -6,6 +6,7 @@
   setuptools-scm,
   boto3,
   click,
+  luigi,
   tqdm,
   pyorc,
   plyvel,
@@ -16,6 +17,7 @@
   swh-model,
   swh-storage,
   pytestCheckHook,
+  pytest-click,
   pytest-kafka,
   pytest-mock,
   tzdata,
@@ -24,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-export";
-  version = "1.8.0";
+  version = "1.11.7";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -33,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-export";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n97MMYn7EmTrv411YSxUD1+zfbFB8KOSns44N3NqqV8=";
+    hash = "sha256-aDIGbkyRMNoQOdlXwqfLyRqDfK6jNFMVFJv67OY1SCg=";
   };
 
   build-system = [
@@ -44,6 +46,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     boto3
     click
+    luigi
     tqdm
     pyorc
     plyvel
@@ -63,6 +66,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-click
     pytest-kafka
     pytest-mock
     pkgs.zstd
