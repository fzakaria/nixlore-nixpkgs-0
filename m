From: "Woeter" <skippedlead@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.options.showDefs: add attributes limit
Date: Fri, 13 Nov 2026 06:57:01 +0000
Message-ID: <587538.patch.b24fbc59abed@nixpkgs.nixlore.dev>
In-Reply-To: <587538@nixpkgs.nixlore.dev>
References: <587538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587538/commits/b24fbc59abedf77fd2427fa4e34ee8a707780375
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (OpenAI GPT-6)
---
 lib/options.nix                           |  2 +-
 lib/tests/modules.sh                      |  3 +++
 lib/tests/modules/error-large-attrset.nix | 18 ++++++++++++++++++
 3 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/error-large-attrset.nix

diff --git a/lib/options.nix b/lib/options.nix
index 158cbac09613..69e445ec882e 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -839,7 +839,7 @@ rec {
       let
         # Pretty print the value for display, if successful
         prettyEval = builtins.tryEval (
-          lib.generators.toPretty { } (
+          lib.generators.toPretty { maxAttrs = 8; } (
             lib.generators.withRecursion {
               depthLimit = 10;
               throwOnDepthLimit = false;
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index d8a041cf2649..73fb6f87000e 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -205,6 +205,9 @@ checkConfigOutput '^true$' config.assertion ./gvariant.nix
 
 checkConfigOutput '"ok"' config.result ./specialArgs-lib.nix
 
+# Large invalid option values should not evaluate omitted attributes.
+checkConfigError 'A definition for option .value. is not of type .package.. Definition values:\n\s*- In .*:\n\s*\{\n\s*a = 1;' config.value ./error-large-attrset.nix
+
 # https://github.com/NixOS/nixpkgs/pull/131205
 # We currently throw this error already in `config`, but throwing in `config.wrong1` would be acceptable.
 checkConfigError 'It seems as if you.re trying to declare an option by placing it into .config. rather than .options.' config.wrong1 ./error-mkOption-in-config.nix
diff --git a/lib/tests/modules/error-large-attrset.nix b/lib/tests/modules/error-large-attrset.nix
new file mode 100644
index 000000000000..9e020f7b15c9
--- /dev/null
+++ b/lib/tests/modules/error-large-attrset.nix
@@ -0,0 +1,18 @@
+{ lib, ... }:
+{
+  options.value = lib.mkOption {
+    type = lib.types.package;
+  };
+
+  config.value = {
+    a = 1;
+    b = 2;
+    c = 3;
+    d = 4;
+    e = 5;
+    f = 6;
+    g = 7;
+    h = 8;
+    i = throw "This omitted attribute must not be evaluated";
+  };
+}
