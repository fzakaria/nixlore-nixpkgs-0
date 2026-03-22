From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/modules: Add error message test for pushing down non-attrsets
Date: Sun, 22 Mar 2026 06:10:52 +0000
Message-ID: <502117.patch.d48a370de11c@nixpkgs.nixlore.dev>
In-Reply-To: <502117@nixpkgs.nixlore.dev>
References: <502117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502117/commits/d48a370de11ccfd407d12ee3f15ac6e7ceedc5cc
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                           | 2 ++
 lib/tests/modules/test-push-down-non-attrs.nix | 5 +++++
 2 files changed, 7 insertions(+)
 create mode 100644 lib/tests/modules/test-push-down-non-attrs.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index aa9d3443fb6a..bf309a604f26 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -171,6 +171,8 @@ checkConfigError() {
 # Shorthand meta attribute does not duplicate the config
 checkConfigOutput '^"one two"$' config.result ./shorthand-meta.nix
 
+checkConfigError "In module .*test-push-down-non-attrs.nix., you're trying to define a value of type \`bool'\n\s*rather than an attribute set for the option" config ./test-push-down-non-attrs.nix
+
 checkConfigOutput '^true$' config.result ./test-mergeAttrDefinitionsWithPrio.nix
 
 # Check that a module argument is passed, also when a default is available
diff --git a/lib/tests/modules/test-push-down-non-attrs.nix b/lib/tests/modules/test-push-down-non-attrs.nix
new file mode 100644
index 000000000000..ce9222ca3cfd
--- /dev/null
+++ b/lib/tests/modules/test-push-down-non-attrs.nix
@@ -0,0 +1,5 @@
+{ lib, ... }:
+
+{
+  config = lib.mkIf true true;
+}
