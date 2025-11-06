From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ratarmountcore: disable broken test path
Date: Thu, 06 Nov 2025 19:57:51 +0000
Message-ID: <459245.patch.703e6a5a8a88@nixpkgs.nixlore.dev>
In-Reply-To: <459245@nixpkgs.nixlore.dev>
References: <459245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459245/commits/703e6a5a8a8885ca120356b39b623675a9bef032
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ratarmountcore/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
index 307ee52524ae..86eb944f6dc2 100644
--- a/pkgs/development/python-modules/ratarmountcore/default.nix
+++ b/pkgs/development/python-modules/ratarmountcore/default.nix
@@ -68,6 +68,8 @@ buildPythonPackage rec {
     # on a system with 96 GB RAM. In order to avoid build errors on "low"-memory systems, this
     # test is disabled for now.
     "tests/test_BlockParallelReaders.py"
+    # Depends on data files embedded in the test directory
+    "tests/test_AutoMountLayer.py"
   ];
 
   disabledTests = [
