From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/types: add test for regression of either
Date: Sat, 30 Aug 2025 09:21:51 +0000
Message-ID: <438558.patch.1ffc2aab734e@nixpkgs.nixlore.dev>
In-Reply-To: <438558@nixpkgs.nixlore.dev>
References: <438558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558/commits/1ffc2aab734e4e1ab792305860efe05f3fee02d7
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For details see github.com/NixOS/nixpkgs/issues/438459
---
 lib/tests/modules.sh                  | 4 ++++
 lib/tests/modules/freeform-either.nix | 7 +++++++
 2 files changed, 11 insertions(+)
 create mode 100644 lib/tests/modules/freeform-either.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index fbbccd8172f6..5c715bc7f8c9 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -257,6 +257,10 @@ checkConfigError 'A definition for option .* is not of type.*between.*-21 and 43
 # types.either
 checkConfigOutput '^42$' config.value ./declare-either.nix ./define-value-int-positive.nix
 checkConfigOutput '^"24"$' config.value ./declare-either.nix ./define-value-string.nix
+
+# Check regression detected in https://github.com/NixOS/nixpkgs/issues/438459
+# Can be removed after 26.05 release.
+checkConfigOutput '^"bar"$' config.foo ./freeform-either.nix
 # types.oneOf
 checkConfigOutput '^42$' config.value ./declare-oneOf.nix ./define-value-int-positive.nix
 checkConfigOutput '^\[\]$' config.value ./declare-oneOf.nix ./define-value-list.nix
diff --git a/lib/tests/modules/freeform-either.nix b/lib/tests/modules/freeform-either.nix
new file mode 100644
index 000000000000..edbd35931543
--- /dev/null
+++ b/lib/tests/modules/freeform-either.nix
@@ -0,0 +1,7 @@
+{ lib, ... }:
+{
+  # Proper type would be attrsOf (either int str)
+  # This checks backwards compatibility for the incorrect usage of either
+  freeformType = lib.types.either lib.types.int lib.types.str;
+  foo = "bar";
+}
