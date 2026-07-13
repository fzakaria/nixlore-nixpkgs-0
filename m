From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.attrsets.mergeAttrsList: improve testMergeAttrsListExampleMany
Date: Mon, 13 Jul 2026 02:40:06 +0000
Message-ID: <541292.patch.c338c106d8c1@nixpkgs.nixlore.dev>
In-Reply-To: <541292@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292/commits/c338c106d8c166eed6fd4d83d4cdbee00f831420
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It previously didn't test that later elements take precedence because
duplicate keys referred to the same value.
---
 lib/tests/misc.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 4223f517b839..d194288a0f73 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2292,9 +2292,10 @@ runTests {
             m:
             let
               # Integer divide n by two to create duplicate attributes
-              str = "halfn${toString (n / 2)}m${toString m}";
+              key = "halfn${toString (n / 2)}m${toString m}";
+              val = "n${toString n}m${toString m}";
             in
-            nameValuePair str str
+            nameValuePair key val
           ) 100
         )
       ) 100;
