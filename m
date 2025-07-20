From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python3Packages.trie: 3.0.1 -> 3.1.0
Date: Sun, 20 Jul 2025 09:38:44 +0000
Message-ID: <426863.patch.1465130c0558@nixpkgs.nixlore.dev>
In-Reply-To: <426863@nixpkgs.nixlore.dev>
References: <426863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426863/commits/1465130c05585ca75e5d84a003c9f971be25d99c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trie/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trie/default.nix b/pkgs/development/python-modules/trie/default.nix
index 5e1359151709..4a8baa0082d9 100644
--- a/pkgs/development/python-modules/trie/default.nix
+++ b/pkgs/development/python-modules/trie/default.nix
@@ -13,18 +13,19 @@
   hypothesis,
   pytestCheckHook,
   pytest-xdist,
+  pydantic,
 }:
 
 buildPythonPackage rec {
   pname = "trie";
-  version = "3.0.1";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ethereum";
     repo = "py-trie";
     tag = "v${version}";
-    hash = "sha256-kG/5ijckiEOfB5y1c3Yqudqnb1MDbPD25YZZM+H13Lw=";
+    hash = "sha256-QDywlAyFbQGgkATVifdixlnob4Tmsvr/VZ1rafzWKrU=";
   };
 
   build-system = [ setuptools ];
@@ -41,6 +42,7 @@ buildPythonPackage rec {
     hypothesis
     pytestCheckHook
     pytest-xdist
+    pydantic
   ]
   ++ eth-hash.optional-dependencies.pycryptodome;
 
@@ -49,6 +51,7 @@ buildPythonPackage rec {
     "test_fixtures_exist"
     "test_bin_trie_update_value"
     "test_branch_updates"
+    "test_install_local_wheel"
   ];
   disabledTestPaths = [ "tests/core/test_iter.py" ];
 
