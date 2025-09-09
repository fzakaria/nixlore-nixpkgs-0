From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] ci/eval/attrpaths: remove left-over condition
Date: Tue, 09 Sep 2025 12:18:12 +0000
Message-ID: <441448.patch.d332267042a0@nixpkgs.nixlore.dev>
In-Reply-To: <441448@nixpkgs.nixlore.dev>
References: <441448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441448/commits/d332267042a0853216886acd6a15deff08585a37
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This condition doesn't make a difference anymore, ever since we removed
the tryEval code from this file and had already enabled unfree packages
earlier anyway.

(cherry picked from commit 9524a21fe03039b17b259fd95de606118fed6832)
---
 ci/eval/attrpaths.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/ci/eval/attrpaths.nix b/ci/eval/attrpaths.nix
index c4e9db24b20e..365f16da230e 100644
--- a/ci/eval/attrpaths.nix
+++ b/ci/eval/attrpaths.nix
@@ -50,14 +50,6 @@ let
         then
           [ path ]
 
-        # Even wackier case: we have meta.broken==true jobs with
-        # !meta.broken jobs as subattributes with license=unfree, and
-        # check-meta.nix won't throw an "unfree" failure because the
-        # enclosing derivation is marked broken.  Yeah.  Bonkers.
-        # We should just forbid jobsets enclosed by derivations.
-        else if lib.isDerivation value && !value.meta.available then
-          [ ]
-
         else if !(lib.isAttrs value) then
           [ ]
         else
