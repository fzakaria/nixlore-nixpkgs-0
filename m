From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pympler: fix tests for python 3.14
Date: Sun, 25 Jan 2026 19:29:19 +0000
Message-ID: <483733.patch.3b3ba7e09ef8@nixpkgs.nixlore.dev>
In-Reply-To: <483733@nixpkgs.nixlore.dev>
References: <483733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483733/commits/3b3ba7e09ef8aae7271ea74d46f784370e700387
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pympler/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pympler/default.nix b/pkgs/development/python-modules/pympler/default.nix
index 1ea4ea141622..745a578606fe 100644
--- a/pkgs/development/python-modules/pympler/default.nix
+++ b/pkgs/development/python-modules/pympler/default.nix
@@ -50,6 +50,10 @@ buildPythonPackage rec {
     "test_edges_new"
     "test_edges_old"
     "test_split"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # https://github.com/pympler/pympler/issues/177
+    "test_untracked_containers"
   ];
 
   doCheck = stdenv.hostPlatform.isLinux;
