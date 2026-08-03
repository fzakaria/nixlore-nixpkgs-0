From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.crontab: use correct source
Date: Mon, 03 Aug 2026 06:37:20 +0000
Message-ID: <548699.patch.9dc65920a974@nixpkgs.nixlore.dev>
In-Reply-To: <548699@nixpkgs.nixlore.dev>
References: <548699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548699/commits/9dc65920a9744d201015fbc1b3ab795c42fa260b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crontab/default.nix        | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/crontab/default.nix b/pkgs/development/python-modules/crontab/default.nix
index 8887c456072d..b73902e45ecf 100644
--- a/pkgs/development/python-modules/crontab/default.nix
+++ b/pkgs/development/python-modules/crontab/default.nix
@@ -1,39 +1,46 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitLab,
+  fetchFromGitHub,
+  nix-update-script,
   pytestCheckHook,
   python-dateutil,
   pytz,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "crontab";
-  version = "3.3.0";
+  version = "1.0.5";
   pyproject = true;
 
-  src = fetchFromGitLab {
-    owner = "doctormo";
-    repo = "python-crontab";
-    tag = "v${version}";
-    hash = "sha256-eJXtvTRwokbewWrTArHJ2FXGDLvlkGA/5ZZR01koMW8=";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "josiahcarlson";
+    repo = "parse-crontab";
+    tag = finalAttrs.version;
+    hash = "sha256-iZS4vkfp93BK5wp1S3qCg0bC7NcT7o5/nNMRI+SXTws=";
   };
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
+  dependencies = [
     python-dateutil
     pytz
   ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "crontab" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Parse and use crontab schedules in Python";
-    homepage = "https://gitlab.com/doctormo/python-crontab/";
+    homepage = "https://github.com/josiahcarlson/parse-crontab";
+    changelog = "https://github.com/josiahcarlson/parse-crontab/blob/${finalAttrs.src.rev}/changelog.txt";
     license = lib.licenses.lgpl21Only;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
