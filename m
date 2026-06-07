From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.debug.runTests: exclude tests.tests from test cases
Date: Sun, 07 Jun 2026 19:43:38 +0000
Message-ID: <529236.patch.f1d2620dd1dd@nixpkgs.nixlore.dev>
In-Reply-To: <529236@nixpkgs.nixlore.dev>
References: <529236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529236/commits/f1d2620dd1dd58c56290ccb7e6d4a6733e46f55e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix evaluation failure when `tests.tests` is specified empty.
---
 lib/debug.nix      | 2 +-
 lib/tests/misc.nix | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/debug.nix b/lib/debug.nix
index 0132da9d779e..a84645cabf31 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -533,7 +533,7 @@ rec {
             ]
           else
             [ ]
-        ) tests
+        ) (removeAttrs tests [ "tests" ])
       )
     );
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 90d32e6a86bc..d1fc686a96c3 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -196,12 +196,16 @@ runTests {
         empty = runTests { };
         testlist-unspecified-without-prefixed = runTests test-cases-without-prefixed;
         testlist-unspecified-with-prefixed = runTests test-cases;
+        testlist-empty-without-prefixed = runTests (test-cases-without-prefixed // { tests = [ ]; });
+        testlist-empty-with-prefixed = runTests (test-cases // { tests = [ ]; });
         testlist-nonempty = runTests (test-cases // { tests = lib.attrNames test-cases-without-prefixed; });
       };
       expected = {
         empty = [ ];
         testlist-unspecified-without-prefixed = [ ];
         testlist-unspecified-with-prefixed = toResult { inherit (test-cases) test-bar-false; };
+        testlist-empty-without-prefixed = [ ];
+        testlist-empty-with-prefixed = toResult { inherit (test-cases) test-bar-false; };
         testlist-nonempty = toResult { inherit (test-cases) foo-false; };
       };
     };
