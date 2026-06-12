From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs manual: document version testing of the current package with finalAttrs
Date: Fri, 12 Jun 2026 08:06:10 +0000
Message-ID: <530971.patch.9d79b595d796@nixpkgs.nixlore.dev>
In-Reply-To: <530971@nixpkgs.nixlore.dev>
References: <530971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530971/commits/9d79b595d796e7ac0c813247e4f6fed553c588cf
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/testers.chapter.md | 20 ++++++++++++++++++++
 doc/redirects.json                   |  3 +++
 2 files changed, 23 insertions(+)

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index a616742fbb3b..550db0a5771c 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -308,6 +308,26 @@ A common usage of the `version` attribute is to specify `version = "v${version}"
 
 :::
 
+:::{.example #ex-testversion-finalAttrs}
+
+# Check a program in its own derivation with `finalAttrs`
+
+In a package.nix, the current package can be referenced using [the `finalAttrs` pattern](#mkderivation-recursive-attributes):
+
+```nix
+{
+  stdenv,
+  # ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+  #...
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  #...
+})
+```
+
+:::
+
 ## `testBuildFailure` {#tester-testBuildFailure}
 
 Make sure that a build does not succeed. This is useful for testing testers.
diff --git a/doc/redirects.json b/doc/redirects.json
index 19ac1ce89977..ce03b067f42f 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2255,6 +2255,9 @@
   "ex-testversion-hello": [
     "index.html#ex-testversion-hello"
   ],
+  "ex-testversion-finalAttrs": [
+    "index.html#ex-testversion-finalAttrs"
+  ],
   "ex-testversion-different-commandversion": [
     "index.html#ex-testversion-different-commandversion"
   ],
