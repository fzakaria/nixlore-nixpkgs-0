From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] lib/tests/modules: make sure options stay lazy in unmatched definitions
Date: Thu, 05 Nov 2026 00:39:14 +0000
Message-ID: <583396.patch.4e47504aac2a@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/4e47504aac2ad7bed9f03b61b8faf7a4f656d1b0
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                                 |  1 +
 .../modules/options-lazy-in-unmatched-defns.nix      | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 lib/tests/modules/options-lazy-in-unmatched-defns.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 72ca379f40df..d8a041cf2649 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -173,6 +173,7 @@ checkConfigOutput '^"one two"$' config.result ./shorthand-meta.nix
 
 checkConfigError "In module .*test-push-down-non-attrs.nix., you're trying to define a value of type \`bool'\n\s*rather than an attribute set for the option" config ./test-push-down-non-attrs.nix
 checkConfigError "In module .*test-push-down-non-attrs-nested.nix., you're trying to define a value of type \`bool'\n\s*rather than an attribute set for the option\n\s*\`a\.b'!" config.a.b.c ./test-push-down-non-attrs-nested.nix
+checkConfigOutput '^1$' config.a.b.x ./options-lazy-in-unmatched-defns.nix
 
 checkConfigOutput '^true$' config.result ./test-mergeAttrDefinitionsWithPrio.nix
 checkConfigOutput '^true$' config.result ./test-fixupOptionType-idempotent.nix
diff --git a/lib/tests/modules/options-lazy-in-unmatched-defns.nix b/lib/tests/modules/options-lazy-in-unmatched-defns.nix
new file mode 100644
index 000000000000..b4c288c40e96
--- /dev/null
+++ b/lib/tests/modules/options-lazy-in-unmatched-defns.nix
@@ -0,0 +1,12 @@
+{ lib, options, ... }:
+
+{
+  options.a.b = lib.mkOption {
+    type = lib.types.attrs;
+    default = { };
+  };
+
+  # Reading a nested option's declarations must not require the definitions
+  # under its parent, e.g. to check them for unmatched definitions.
+  config.a = if options.a.b.declarations != [ ] then { b.x = 1; } else { };
+}
