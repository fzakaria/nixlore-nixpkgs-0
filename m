From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zcbor: fix build with cbor2 6
Date: Mon, 16 Nov 2026 01:00:48 +0000
Message-ID: <588833.patch.a2c20844134e@nixpkgs.nixlore.dev>
In-Reply-To: <588833@nixpkgs.nixlore.dev>
References: <588833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588833/commits/a2c20844134eb0c5028b13010bf578cca285a4a5
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cbor2 6.0 removed CBORDecodeValueError and returns immutable containers inside tagged items.
zcbor 0.9.1 fails to import with it, and even with the import fixed, decoding tagged structures
such as COSE_Sign1 fails. Upstream 0.9.2 only pins cbor2 below 6.

Apply the cbor2 6 support that upstream backported to the release/0.9.x branch in
https://github.com/nordicsemi/zcbor/pull/668. It keeps working with cbor2 5, and also fixes
reading binary CBOR input files and validating bools as integers. The test and requirements
hunks are excluded because the PyPI sdist ships neither the tests nor the cbor2 pin.
---
 .../python-modules/zcbor/default.nix          | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/pkgs/development/python-modules/zcbor/default.nix b/pkgs/development/python-modules/zcbor/default.nix
index 95cc1764786d..058be3199549 100644
--- a/pkgs/development/python-modules/zcbor/default.nix
+++ b/pkgs/development/python-modules/zcbor/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
 
   # build dependencies
   setuptools,
@@ -22,6 +23,50 @@ buildPythonPackage rec {
     hash = "sha256-wEkYOS4tuxTG8DjXduLqawnDS6ECiwRardfDqVYWvDg=";
   };
 
+  # https://github.com/nordicsemi/zcbor/pull/668, also fixed in the next upstream release
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/nordicsemi/zcbor/commit/59f5fc0f71153be58fd87071ed9eff7452c86acc.patch";
+      excludes = [
+        "scripts/requirements-base.txt"
+        "tests/*"
+      ];
+      hash = "sha256-DHbooKWQMvAGdR5E1sC9njMyz2AK7/dt7yhLDjNQ4qE=";
+    })
+    (fetchpatch {
+      url = "https://github.com/nordicsemi/zcbor/commit/e64f102ad4242304aa506e429f724f2816df3045.patch";
+      excludes = [
+        "scripts/requirements-base.txt"
+        "tests/*"
+      ];
+      hash = "sha256-EPJSmAYjpd9yYiMl+Krm24veVcyvtKNj5SHtMw4D4Cc=";
+    })
+    (fetchpatch {
+      url = "https://github.com/nordicsemi/zcbor/commit/4ec3d244cf3f23825c5e661b0ef1aab2b4012e72.patch";
+      excludes = [
+        "scripts/requirements-base.txt"
+        "tests/*"
+      ];
+      hash = "sha256-Nz02yCVkr0rYNjI9XbKcXo1zDT4HOREoejANtZVNMIQ=";
+    })
+    (fetchpatch {
+      url = "https://github.com/nordicsemi/zcbor/commit/3d9eae8c28e2341ed4796236f42cc944230344a0.patch";
+      excludes = [
+        "scripts/requirements-base.txt"
+        "tests/*"
+      ];
+      hash = "sha256-aJcs8GrsAXvlDtalmiUQw5FA2L/YmxwoPeRjzu3aF/s=";
+    })
+    (fetchpatch {
+      url = "https://github.com/nordicsemi/zcbor/commit/b63e811af7847baec7d8a738a14a7f1e9b8db84d.patch";
+      excludes = [
+        "scripts/requirements-base.txt"
+        "tests/*"
+      ];
+      hash = "sha256-tc7t2jf4QG8HS4azTREO2rewZyVzTjIg7UC5hPs41iE=";
+    })
+  ];
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
