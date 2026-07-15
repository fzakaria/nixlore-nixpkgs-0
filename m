From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyiceberg: allow rich 15
Date: Wed, 15 Jul 2026 00:24:39 +0000
Message-ID: <542007.patch.8890d563486b@nixpkgs.nixlore.dev>
In-Reply-To: <542007@nixpkgs.nixlore.dev>
References: <542007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542007/commits/8890d563486b4fbd8c71c384f6dfa1fb001b0574
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyiceberg/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
index da85a22cde01..bbe20d0dd4b3 100644
--- a/pkgs/development/python-modules/pyiceberg/default.nix
+++ b/pkgs/development/python-modules/pyiceberg/default.nix
@@ -79,6 +79,11 @@ buildPythonPackage (finalAttrs: {
   # Prevents the cython build to fail silently
   env.CIBUILDWHEEL = "1";
 
+  pythonRelaxDeps = [
+    # rich<15.0.0,>=10.11.0 not satisfied by version 15.0.0
+    "rich"
+  ];
+
   dependencies = [
     cachetools
     click
@@ -289,6 +294,10 @@ buildPythonPackage (finalAttrs: {
     # Timing sensitive
     # AssertionError: assert 8 == 5
     "test_hive_wait_for_lock"
+
+    # Schema comparison faildue to `string` becoming `large_string`
+    "test_read_map "
+    "test_projection_maps_of_structs"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # ImportError: The pyarrow installation is not built with support for 'GcsFileSystem'
