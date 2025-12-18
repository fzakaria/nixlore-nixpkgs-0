From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.submitit: cleanup dependencies and disabled tests
Date: Thu, 18 Dec 2025 23:41:58 +0000
Message-ID: <472221.patch.acfa1f8b5bc3@nixpkgs.nixlore.dev>
In-Reply-To: <472221@nixpkgs.nixlore.dev>
References: <472221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472221/commits/acfa1f8b5bc3c1fcb7e6823e9c46de2bb394a5d0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/submitit/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/submitit/default.nix b/pkgs/development/python-modules/submitit/default.nix
index 550db28bdfe4..cf15989cdc91 100644
--- a/pkgs/development/python-modules/submitit/default.nix
+++ b/pkgs/development/python-modules/submitit/default.nix
@@ -30,7 +30,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    # event_loop was removed in pytest-asyncio 1.x
     pytest-asyncio
   ];
 
@@ -40,13 +39,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # These tests are broken
-    "test_snapshot"
-    "test_snapshot_excludes"
-    "test_job_use_snapshot_cwd"
-    "test_job_use_snapshot_modules"
-    "test_nested_pickling"
     "test_setup"
-    "test_requeuing"
   ];
 
   meta = {
