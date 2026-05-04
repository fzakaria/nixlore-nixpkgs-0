From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.neo: 0.14.3 -> 0.14.4
Date: Mon, 04 May 2026 16:29:29 +0000
Message-ID: <516564.patch.1a1e595cc53a@nixpkgs.nixlore.dev>
In-Reply-To: <516564@nixpkgs.nixlore.dev>
References: <516564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516564/commits/1a1e595cc53a9f7c17d629584c3ff00e869e65e9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/neo/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/neo/default.nix b/pkgs/development/python-modules/neo/default.nix
index 75a7a490d951..4644774549d6 100644
--- a/pkgs/development/python-modules/neo/default.nix
+++ b/pkgs/development/python-modules/neo/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "neo";
-  version = "0.14.3";
+  version = "0.14.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NeuralEnsemble";
     repo = "python-neo";
     tag = version;
-    hash = "sha256-y2MGzIfF+KrEzdjUxiDaU1ZKBK5FksX1IBJdc9RvLhM=";
+    hash = "sha256-VdT7PFSle8HxWfsPrrI+mHtsTO315+Sw0RGx8HSYtwk=";
   };
 
   build-system = [ setuptools ];
@@ -42,6 +42,11 @@ buildPythonPackage rec {
     "neo/test/rawiotest/test_maxwellrawio.py"
   ];
 
+  disabledTests = [
+    # numpy 2.x boolean index strictness regression
+    "test__time_slice_deepcopy_data"
+  ];
+
   pythonImportsCheck = [ "neo" ];
 
   meta = {
