From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click: 8.1.8 -> 8.2.2
Date: Mon, 28 Jul 2025 04:02:46 +0000
Message-ID: <428979.patch.afcaebd6a9ff@nixpkgs.nixlore.dev>
In-Reply-To: <428979@nixpkgs.nixlore.dev>
References: <428979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428979/commits/afcaebd6a9ff48241faa11841af80e9a255d9396
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
index ec105f1ef7d5..8965a685f52f 100644
--- a/pkgs/development/python-modules/click/default.nix
+++ b/pkgs/development/python-modules/click/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "click";
-  version = "8.1.8";
+  version = "8.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "pallets";
     repo = "click";
     tag = version;
-    hash = "sha256-pAAqf8jZbDfVZUoltwIFpov/1ys6HSYMyw3WV2qcE/M=";
+    hash = "sha256-cBvibVZKCppFJiRS8MNc3YT1JxmlXhRci7LHsrd4JGs=";
   };
 
   build-system = [ flit-core ];
@@ -37,6 +37,10 @@ buildPythonPackage rec {
   disabledTests = [
     # test fails with filename normalization on zfs
     "test_file_surrogates"
+
+    # AssertionError: Unexpected pager output in test case
+    # https://github.com/pallets/click/issues/2899
+    "test_echo_via_pager"
   ];
 
   passthru.tests = {
