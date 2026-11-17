From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python315Packages.exceptiongroup: disable failing test
Date: Tue, 17 Nov 2026 09:43:32 +0000
Message-ID: <589427.patch.1112a123dbf1@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/1112a123dbf1cb6908cab36366e80dea23add769
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exceptiongroup/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/exceptiongroup/default.nix b/pkgs/development/python-modules/exceptiongroup/default.nix
index db0f6ab750ff..753d23c96b74 100644
--- a/pkgs/development/python-modules/exceptiongroup/default.nix
+++ b/pkgs/development/python-modules/exceptiongroup/default.nix
@@ -52,6 +52,9 @@ buildPythonPackage rec {
     # RecursionError not raised
     "test_deep_split"
     "test_deep_subgroup"
+  ] ++ lib.optionals (pythonAtLeast "3.15") [
+    # Smarter AttributeError message that is not matched
+    "test_nameerror_suggestions_in_group"
   ];
 
   pythonImportsCheck = [ "exceptiongroup" ];
