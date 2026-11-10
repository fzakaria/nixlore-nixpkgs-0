From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] lib/tests/modules: make sure context is printed for mkIf/mkMerge
Date: Tue, 10 Nov 2026 17:56:38 +0000
Message-ID: <586292.patch.7e685d58d68f@nixpkgs.nixlore.dev>
In-Reply-To: <586292@nixpkgs.nixlore.dev>
References: <586292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586292/commits/7e685d58d68f1eaba09bd5df74e5ad16dac7ee67
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These originally regressed in a previous commit. Tests by Philip in PR
review.

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 lib/tests/modules.sh                              | 4 ++++
 lib/tests/modules/define-enable-mkIf-throw.nix    | 4 ++++
 lib/tests/modules/define-enable-mkMerge-throw.nix | 4 ++++
 3 files changed, 12 insertions(+)
 create mode 100644 lib/tests/modules/define-enable-mkIf-throw.nix
 create mode 100644 lib/tests/modules/define-enable-mkMerge-throw.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index d8a041cf2649..05e8eec11c4f 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -282,6 +282,10 @@ checkConfigError 'The option .* does not exist. Definition values:\n\s*- In .*'
 checkConfigError 'while evaluating a definition from `.*/define-enable-abort.nix' config.enable ./define-enable-abort.nix
 checkConfigError 'while evaluating the error message for definitions for .enable., which is an option that does not exist' config.enable ./define-enable-abort.nix
 
+# Check that context is printed when mkIf/mkMerge throw
+checkConfigError 'while evaluating definitions from `.*/define-enable-mkIf-throw.nix' config.enable ./declare-enable.nix ./define-enable-mkIf-throw.nix
+checkConfigError 'while evaluating definitions from `.*/define-enable-mkMerge-throw.nix' config.enable ./declare-enable.nix ./define-enable-mkMerge-throw.nix
+
 # Check boolByOr type.
 checkConfigOutput '^false$' config.value.falseFalse ./boolByOr.nix
 checkConfigOutput '^true$' config.value.trueFalse ./boolByOr.nix
diff --git a/lib/tests/modules/define-enable-mkIf-throw.nix b/lib/tests/modules/define-enable-mkIf-throw.nix
new file mode 100644
index 000000000000..71685e9a8e88
--- /dev/null
+++ b/lib/tests/modules/define-enable-mkIf-throw.nix
@@ -0,0 +1,4 @@
+{ lib, ... }:
+{
+  config.enable = lib.mkIf (throw "oops") true;
+}
diff --git a/lib/tests/modules/define-enable-mkMerge-throw.nix b/lib/tests/modules/define-enable-mkMerge-throw.nix
new file mode 100644
index 000000000000..32619e82a491
--- /dev/null
+++ b/lib/tests/modules/define-enable-mkMerge-throw.nix
@@ -0,0 +1,4 @@
+{ lib, ... }:
+{
+  config.enable = lib.mkMerge [ (throw "oops") ];
+}
