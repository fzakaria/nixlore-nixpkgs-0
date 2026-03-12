From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.colcon-cargo: disable broken tests
Date: Thu, 12 Mar 2026 20:26:07 +0000
Message-ID: <499366.patch.c382b2eda8a0@nixpkgs.nixlore.dev>
In-Reply-To: <499366@nixpkgs.nixlore.dev>
References: <499366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499366/commits/c382b2eda8a00691415e2df160ab80bdfad4359d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests attempt to download from outside at test time
---
 pkgs/development/python-modules/colcon-cargo/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/colcon-cargo/default.nix b/pkgs/development/python-modules/colcon-cargo/default.nix
index 5311c5ce8196..6ab0c15c79b4 100644
--- a/pkgs/development/python-modules/colcon-cargo/default.nix
+++ b/pkgs/development/python-modules/colcon-cargo/default.nix
@@ -38,6 +38,12 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
+  disabledTests = [
+    # Attempts to download https://index.crates.io/config.json at test time
+    "test_build_and_test_package"
+    "test_skip_pure_library_package"
+  ];
+
   disabledTestPaths = [
     # Skip the linter tests
     "test/test_flake8.py"
