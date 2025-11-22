From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "python3Packages.symbex: disable tests broken due to click 8.2.0"
Date: Sat, 22 Nov 2025 18:43:19 +0000
Message-ID: <464066.patch.53328cb2a4dc@nixpkgs.nixlore.dev>
In-Reply-To: <464066@nixpkgs.nixlore.dev>
References: <464066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464066/commits/53328cb2a4dc1c209cda22783bc4b6eaf0291667
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3c25c6c08bec800eab39577d931c89817ddf4b73.
---
 pkgs/development/python-modules/symbex/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/symbex/default.nix b/pkgs/development/python-modules/symbex/default.nix
index 94cb8baf6d0b..47405f4b8223 100644
--- a/pkgs/development/python-modules/symbex/default.nix
+++ b/pkgs/development/python-modules/symbex/default.nix
@@ -35,15 +35,6 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
-  disabledTests = [
-    # Broken due to click 8.2.0 update
-    # https://github.com/simonw/symbex/issues/48
-    "test_output"
-    "test_replace"
-    "test_replace_errors"
-    "test_errors"
-  ];
-
   meta = {
     description = "Find the Python code for specified symbols";
     homepage = "https://github.com/simonw/symbex";
