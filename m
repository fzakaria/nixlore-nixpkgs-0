From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] lib.types: add types.option
Date: Mon, 16 Mar 2026 03:53:04 +0000
Message-ID: <500287.patch.058fee04d887@nixpkgs.nixlore.dev>
In-Reply-To: <500287@nixpkgs.nixlore.dev>
References: <500287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500287/commits/058fee04d887ac346be7d81138aa168b39667f9b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/tests/modules.sh         |  3 +++
 lib/tests/modules/option.nix | 15 +++++++++++++++
 lib/types.nix                |  7 +++++++
 3 files changed, 25 insertions(+)
 create mode 100644 lib/tests/modules/option.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index aa9d3443fb6a..6d662ca13b76 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -704,6 +704,9 @@ checkConfigError 'In module .*/options-type-error-configuration.nix: expected an
 # Check that that merging of option collisions doesn't depend on type being set
 checkConfigError 'The option .group..*would be a parent of the following options, but its type .<no description>. does not support nested options.\n\s*- option.s. with prefix .group.enable..*' config.group.enable ./merge-typeless-option.nix
 
+# types.option
+checkConfigOutput '^10$' config.anOption ./option.nix
+
 # Test that types.optionType merges types correctly
 checkConfigOutput '^10$' config.theOption.int ./optionTypeMerging.nix
 checkConfigOutput '^"hello"$' config.theOption.str ./optionTypeMerging.nix
diff --git a/lib/tests/modules/option.nix b/lib/tests/modules/option.nix
new file mode 100644
index 000000000000..bf48822d1d22
--- /dev/null
+++ b/lib/tests/modules/option.nix
@@ -0,0 +1,15 @@
+{ config, lib, ... }:
+{
+  options = {
+    theOption = lib.mkOption {
+      type = lib.types.option;
+    };
+    anOption = config.theOption;
+  };
+  config = {
+    theOption = lib.mkOption {
+      type = lib.types.int;
+    };
+    anOption = 10;
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 4a859694a6e8..cef33debaba3 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1180,6 +1180,13 @@ rec {
       };
     };
 
+  option = mkOptionType {
+    name = "option";
+    description = "option";
+    descriptionClass = "noun";
+    check = isType "option";
+  };
+
   # The type of a type!
   optionType = mkOptionType {
     name = "optionType";
