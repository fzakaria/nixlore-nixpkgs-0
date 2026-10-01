From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python3Packages.sphinx: disable failing test
Date: Thu, 01 Oct 2026 19:14:50 +0000
Message-ID: <569137.patch.97527cab907a@nixpkgs.nixlore.dev>
In-Reply-To: <569137@nixpkgs.nixlore.dev>
References: <569137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569137/commits/97527cab907a2fbdbbe3189b2cb353cd2c5a5fa6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b74743ab1c9a71dffa6981316edfcb3569acfc6e)
---
 pkgs/development/python-modules/sphinx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index fb99c84de0bd..fcbcf98a9f63 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -136,6 +136,8 @@ buildPythonPackage rec {
     "test_load_mappings_cache"
     "test_load_mappings_cache_update"
     "test_load_mappings_cache_revert_update"
+    # https://github.com/sphinx-doc/sphinx/pull/14683
+    "test_cfunction"
   ]
   ++ lib.optionals (pythonAtLeast "3.14") [
     "test_autodoc_special_members"
