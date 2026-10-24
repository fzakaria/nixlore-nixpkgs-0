From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic: disable test failing with typing-extensions 4.16.0
Date: Sat, 24 Oct 2026 20:27:36 +0000
Message-ID: <578488.patch.a7b1d735b9e4@nixpkgs.nixlore.dev>
In-Reply-To: <578488@nixpkgs.nixlore.dev>
References: <578488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578488/commits/a7b1d735b9e48b4a77e9c0ab7aeea41b0c6f1357
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typing_extensions 4.16.0 made sentinels pickleable, which this test
assumes is not the case. upstream fixed this in 2.13+ by disabling the
test when typing-extensions provides sentinel types, but the patch
doesn't cleanly apply when fetched, so it's easiest to just disable the
test.

https://github.com/pydantic/pydantic/commit/a37f3aff090ca342dc5f48304889963530b993f8

Not-cherry-picked-because: unstable is on pydantic 2.13, which has fixed this issue
---
 pkgs/development/python-modules/pydantic/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index a34ffbb95b29..7080daef4525 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -80,6 +80,12 @@ buildPythonPackage rec {
 
     # avoid cyclic dependency
     "tests/test_docs.py"
+
+    # typing_extensions 4.16.0 made sentinels pickleable, which this test
+    # assumes is not the case. fixed upstream by conditionally disabling the
+    # test, but patch does not cleanly apply.
+    # https://github.com/pydantic/pydantic/commit/a37f3aff090ca342dc5f48304889963530b993f8
+    "tests/test_missing_sentinel.py::test_missing_sentinel_pickle"
   ];
 
   pythonImportsCheck = [ "pydantic" ];
