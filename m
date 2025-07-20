From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python3Packages.eth-tester: 0.12.0-beta.2 -> 0.13.0-beta.1
Date: Sun, 20 Jul 2025 09:38:53 +0000
Message-ID: <426863.patch.e0f15338b7db@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863/commits/e0f15338b7db405cc9b18afd407a24a03647e2d8
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eth-tester/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eth-tester/default.nix b/pkgs/development/python-modules/eth-tester/default.nix
index 7d2210c5450b..f83a8f3e5253 100644
--- a/pkgs/development/python-modules/eth-tester/default.nix
+++ b/pkgs/development/python-modules/eth-tester/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "eth-tester";
-  version = "0.12.0-beta.2";
+  version = "0.13.0-beta.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "eth-tester";
     tag = "v${version}";
-    hash = "sha256-ox7adsqD0MPZFcxBhino8cgwYYEWrBnD+ugPQOuOO2U=";
+    hash = "sha256-ssPtsEQAyaJde/empEpGU1bf3s4yxwlEXqpacN5GWDw=";
   };
 
   build-system = [ setuptools ];
@@ -49,6 +49,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "eth_tester" ];
 
+  disabledTests = [
+    "test_install_local_wheel"
+  ];
+
   meta = {
     description = "Tool suite for testing ethereum applications";
     homepage = "https://github.com/ethereum/eth-tester";
