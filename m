From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] lib/tests/modules: make sure the error communicates the nested path
Date: Thu, 05 Nov 2026 00:39:04 +0000
Message-ID: <583396.patch.a628ffcc9f86@nixpkgs.nixlore.dev>
In-Reply-To: <583396@nixpkgs.nixlore.dev>
References: <583396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583396/commits/a628ffcc9f866546be7220537ed7ac8e28800a6e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression test for 3d8f3041ebd34f8df5f66ec6bfcf3bd5fc591eab
---
 lib/tests/modules.sh                                  | 1 +
 lib/tests/modules/test-push-down-non-attrs-nested.nix | 6 ++++++
 2 files changed, 7 insertions(+)
 create mode 100644 lib/tests/modules/test-push-down-non-attrs-nested.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index a8d57dd19544..9de415536dd1 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -172,6 +172,7 @@ checkConfigError() {
 checkConfigOutput '^"one two"$' config.result ./shorthand-meta.nix
 
 checkConfigError "In module .*test-push-down-non-attrs.nix., you're trying to define a value of type \`bool'\n\s*rather than an attribute set for the option" config ./test-push-down-non-attrs.nix
+checkConfigError "In module .*test-push-down-non-attrs-nested.nix., you're trying to define a value of type \`bool'\n\s*rather than an attribute set for the option\n\s*\`a\.b'!" config.a.b.c ./test-push-down-non-attrs-nested.nix
 
 checkConfigOutput '^true$' config.result ./test-mergeAttrDefinitionsWithPrio.nix
 
diff --git a/lib/tests/modules/test-push-down-non-attrs-nested.nix b/lib/tests/modules/test-push-down-non-attrs-nested.nix
new file mode 100644
index 000000000000..b529f7bcf2b1
--- /dev/null
+++ b/lib/tests/modules/test-push-down-non-attrs-nested.nix
@@ -0,0 +1,6 @@
+{ lib, ... }:
+
+{
+  options.a.b.c = lib.mkOption { type = lib.types.int; };
+  config.a.b = lib.mkIf true true;
+}
