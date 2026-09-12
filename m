From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] doc/guileImportsCheckHook: init hook docs in manual
Date: Sat, 12 Sep 2026 18:05:46 +0000
Message-ID: <562657.patch.3564c9c95b13@nixpkgs.nixlore.dev>
In-Reply-To: <562657@nixpkgs.nixlore.dev>
References: <562657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562657/commits/3564c9c95b13eb742c4378d47ed219cc530d0249
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 doc/hooks/guileImportsCheckHook.section.md | 28 ++++++++++++++++++++++
 doc/nav.json                               |  3 +++
 doc/redirects.json                         |  3 +++
 3 files changed, 34 insertions(+)
 create mode 100644 doc/hooks/guileImportsCheckHook.section.md

diff --git a/doc/hooks/guileImportsCheckHook.section.md b/doc/hooks/guileImportsCheckHook.section.md
new file mode 100644
index 000000000000..5e476df4c63f
--- /dev/null
+++ b/doc/hooks/guileImportsCheckHook.section.md
@@ -0,0 +1,28 @@
+# `guileImportsCheckHook` {#guileImportsCheckHook}
+
+This hook checks if a guile package can be imported. The hook is automatically
+propagated by `guile`, so using it is as simple as:
+
+```nix
+{
+  lib,
+  stdenv,
+  guile,
+  # ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  # ...
+
+  nativeBuildInputs = [ guile ];
+
+  guileImportsCheck = [
+    "package"
+  ];
+
+  # ...
+})
+```
+
+The `guileImportsCheckHook` package can also included manually in
+`nativeBuildInputs` if one desires.
diff --git a/doc/nav.json b/doc/nav.json
index cc361e87593f..56c6c4492a07 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -364,6 +364,9 @@
                 {
                   "file": "hooks/gnome.section.md"
                 },
+                {
+                  "file": "hooks/guileImportsCheckHook.section.md"
+                },
                 {
                   "file": "hooks/haredo.section.md"
                 },
diff --git a/doc/redirects.json b/doc/redirects.json
index c247c05dcd9b..6a926a0a978f 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -164,6 +164,9 @@
   "ghc-deprecation-policy": [
     "index.html#ghc-deprecation-policy"
   ],
+  "guileImportsCheckHook": [
+    "index.html#guileImportsCheckHook"
+  ],
   "how-channels-work": [
     "index.html#how-channels-work"
   ],
