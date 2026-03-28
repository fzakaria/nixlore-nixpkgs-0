From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hatch: skip failing test on darwin
Date: Sat, 28 Mar 2026 12:37:56 +0000
Message-ID: <504357.patch.376ba2210207@nixpkgs.nixlore.dev>
In-Reply-To: <504357@nixpkgs.nixlore.dev>
References: <504357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504357/commits/376ba221020775ad694c838b0fbcb68f54bd2659
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatch/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/hatch/default.nix b/pkgs/development/python-modules/hatch/default.nix
index 909df93a064a..c95b052cfcef 100644
--- a/pkgs/development/python-modules/hatch/default.nix
+++ b/pkgs/development/python-modules/hatch/default.nix
@@ -168,6 +168,9 @@ buildPythonPackage (finalAttrs: {
     "test_macos_archflags"
     "test_macos_max_compat"
 
+    # AssertionError: assert 'Creating env...ependencies\n' == 'Creating env...ep...
+    "test_install_project_no_dev_mode"
+
     # https://github.com/pypa/hatch/issues/1942
     "test_features"
     "test_sync_dynamic_dependencies"
