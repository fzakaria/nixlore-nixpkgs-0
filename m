From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.generators.toGitINI: merge nested attributes from both forms
Date: Tue, 01 Dec 2026 15:39:51 +0000
Message-ID: <596151.patch.2e7b0e4f3ceb@nixpkgs.nixlore.dev>
In-Reply-To: <596151@nixpkgs.nixlore.dev>
References: <596151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596151/commits/2e7b0e4f3ceb2ddccc1f633043ee31467485b950
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

toGitINI supports two forms of nesting:

    {
      a.b={
        typeA=1;
      };

      "a.b"={
        typeB=1;
      };
    }

Both are valid. In NixOS 26.05, this generates

    [a "b"]
        typeA = 1
        typeB = 1

However it currently generates

    [a "b"]
        typeA = 1

The issue is that when recursing, the "a.b" form is left untouched and a.b
form is recursed into; but they are merged with `//` instead of
recursiveUpdate.

Fixes: e9c2828c5a48 ("lib.generators.toGitINI: only recurse into necessary attributes")
Signed-off-by: Gary Guo <gary@garyguo.net>
(cherry picked from commit f6db934e14deda6d03676b2fc6965d5d18f74512)
---
 lib/generators.nix | 2 +-
 lib/tests/misc.nix | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 94ed848e95cd..6471a6a4e7f2 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -448,7 +448,7 @@ rec {
           ) (attrNames attrs);
           attrsToRewrite = genAttrs namesToRewrite (name: attrs.${name});
         in
-        removeAttrs attrs namesToRewrite // foldl recursiveUpdate { } (recurse [ ] attrsToRewrite);
+        foldl recursiveUpdate (removeAttrs attrs namesToRewrite) (recurse [ ] attrsToRewrite);
 
       toINI_ = toINI { inherit mkKeyValue mkSectionName; };
     in
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0ac59c3e461b..e44bf7cee071 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2923,6 +2923,8 @@ runTests {
         name = "value";
         subsection.value = "test";
       };
+      sendemail.user.from = "John Doe <user@example.org>";
+      "sendemail.user".smtpUser = "user@example.org";
     };
     expected = ''
       [extra]
@@ -2942,6 +2944,10 @@ runTests {
       [includeIf "gitdif:~/src/dir"]
       ${"\t"}path = "~/path/to/conditional.inc"
 
+      [sendemail "user"]
+      ${"\t"}from = "John Doe <user@example.org>"
+      ${"\t"}smtpUser = "user@example.org"
+
       [tag]
       ${"\t"}gpgSign = true
 
