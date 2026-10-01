From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.sphinx: disable failing test
Date: Thu, 01 Oct 2026 20:47:30 +0000
Message-ID: <569174.patch.b74743ab1c9a@nixpkgs.nixlore.dev>
In-Reply-To: <569174@nixpkgs.nixlore.dev>
References: <569174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569174/commits/b74743ab1c9a71dffa6981316edfcb3569acfc6e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index d0822e641783..c299511b40f9 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -147,6 +147,8 @@ buildPythonPackage rec {
     "test_load_mappings_cache"
     "test_load_mappings_cache_update"
     "test_load_mappings_cache_revert_update"
+    # https://github.com/sphinx-doc/sphinx/pull/14683
+    "test_cfunction"
   ]
   ++ lib.optionals (pythonAtLeast "3.14") [
     "test_autodoc_special_members"
