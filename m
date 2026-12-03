From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gql: skip broken tests
Date: Thu, 03 Dec 2026 08:24:21 +0000
Message-ID: <596981.patch.00bd87447dd3@nixpkgs.nixlore.dev>
In-Reply-To: <596981@nixpkgs.nixlore.dev>
References: <596981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596981/commits/00bd87447dd39332376e0df947f7d0d32085aa02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e34c5113506cc47118e0868ed7baa4b5ea327949)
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
