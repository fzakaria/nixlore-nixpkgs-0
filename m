From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.setuptools-git-versioning: run full test suite
Date: Sun, 09 Aug 2026 15:22:14 +0000
Message-ID: <550827.patch.0073e19118c7@nixpkgs.nixlore.dev>
In-Reply-To: <550827@nixpkgs.nixlore.dev>
References: <550827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550827/commits/0073e19118c7348bde59df2127c77c4a9b7d292a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only 1m30s on my 4 core/8 thread laptop now that it uses pytest-xdist.
---
 .../python-modules/setuptools-git-versioning/default.nix   | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
index d01605951df7..0c36b17736b6 100644
--- a/pkgs/development/python-modules/setuptools-git-versioning/default.nix
+++ b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
@@ -10,6 +10,7 @@
   pyprojectVersionPatchHook,
   pytestCheckHook,
   pytest-rerunfailures,
+  pytest-xdist,
   setuptools,
   tomli-w,
 }:
@@ -47,14 +48,10 @@ buildPythonPackage (finalAttrs: {
     git
     pytestCheckHook
     pytest-rerunfailures
+    pytest-xdist
     tomli-w
   ];
 
-  # limit tests because the full suite takes several minutes to run
-  enabledTestMarks = [
-    "important"
-  ];
-
   disabledTests = [
     # runs an isolated build that uses internet to download dependencies
     "test_config_not_used"
