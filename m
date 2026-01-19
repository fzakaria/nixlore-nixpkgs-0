From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/47] python3Packages.hypothesis: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:20 +0000
Message-ID: <481668.patch.b17a55db09be@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/b17a55db09be1346ffe49d31ea833e8f052a9b5a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 4d717c1bde13..25c4db7fb3eb 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -102,13 +102,6 @@ buildPythonPackage rec {
     # calls script with the naked interpreter
     "test_constants_from_running_file"
   ]
-  ++ lib.optionals (pythonOlder "3.10") [
-    # not sure why these tests fail with only 3.9
-    # FileNotFoundError: [Errno 2] No such file or directory: 'git'
-    "test_observability"
-    "test_assume_has_status_reason"
-    "test_observability_captures_stateful_reprs"
-  ]
   ++ lib.optionals (pythonAtLeast "3.12") [
     # AssertionError: assert [b'def      \...   f(): pass'] == [b'def\\', b'    f(): pass']
     # https://github.com/HypothesisWorks/hypothesis/issues/4355
