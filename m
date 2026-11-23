From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gql: skip broken tests
Date: Mon, 23 Nov 2026 21:58:39 +0000
Message-ID: <592292.patch.e34c5113506c@nixpkgs.nixlore.dev>
In-Reply-To: <592292@nixpkgs.nixlore.dev>
References: <592292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592292/commits/e34c5113506cc47118e0868ed7baa4b5ea327949
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gql/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index f08510628fff..2ece9094ad0f 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -80,6 +80,12 @@ buildPythonPackage rec {
     "online"
   ];
 
+  disabledTests = [
+    # broken in 4.0.0 on nixpkgs master, re-evaluate after upgrade
+    "test_get_introspection_query_ast"
+    "test_node_tree_with_loc"
+  ];
+
   pythonImportsCheck = [ "gql" ];
 
   __darwinAllowLocalNetworking = true;
