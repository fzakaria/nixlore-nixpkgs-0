From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] doc: update `makeStupHook` with notes about default substitutions and `__structuredAttrs`
Date: Mon, 03 Aug 2026 07:57:14 +0000
Message-ID: <548713.patch.fedce0664464@nixpkgs.nixlore.dev>
In-Reply-To: <548713@nixpkgs.nixlore.dev>
References: <548713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548713/commits/fedce0664464c01cd18a46964ff877390b6892b7
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/special/makesetuphook.section.md | 7 ++++++-
 doc/redirects.json                                 | 3 +++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/doc/build-helpers/special/makesetuphook.section.md b/doc/build-helpers/special/makesetuphook.section.md
index 0823851aa37e..8b4d8b36c583 100644
--- a/doc/build-helpers/special/makesetuphook.section.md
+++ b/doc/build-helpers/special/makesetuphook.section.md
@@ -45,6 +45,10 @@ pkgs.makeSetupHook
   )
 ```
 
+## Default substitutions {#sec-pkgs.makeSetupHook-default-substitutions}
+
+`@name@`, `@pname@`, `@version@` and `@system@` are always substituted, without being listed in `substitutions`. Everything else must be declared explicitly.
+
 ## Attributes {#sec-pkgs.makeSetupHook-attributes}
 
 * `name` Set the name of the hook.
@@ -52,4 +56,5 @@ pkgs.makeSetupHook
 * `depsTargetTargetPropagated` Non-binary dependencies.
 * `meta`
 * `passthru`
-* `substitutions` Variables for `substituteAll`
+* `substitutions` Mapping of key to substitution value. Each `@key@` in the script is replaced by the corresponding value.
+* `__structuredAttrs` Whether to enable `__structuredAttrs` for the hook derivation itself (not for its consumers, which are unaffected either way).
diff --git a/doc/redirects.json b/doc/redirects.json
index 7a3b05eeb3c7..3f433fe603a3 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2360,6 +2360,9 @@
   "sec-pkgs.makeSetupHook-usage-example": [
     "index.html#sec-pkgs.makeSetupHook-usage-example"
   ],
+  "sec-pkgs.makeSetupHook-default-substitutions": [
+    "index.html#sec-pkgs.makeSetupHook-default-substitutions"
+  ],
   "sec-pkgs.makeSetupHook-attributes": [
     "index.html#sec-pkgs.makeSetupHook-attributes"
   ],
