From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] config: Backport attrPathsDisallowedForInternalUse stub
Date: Fri, 26 Jun 2026 23:45:03 +0000
Message-ID: <535860.patch.71592b6f1bf0@nixpkgs.nixlore.dev>
In-Reply-To: <535860@nixpkgs.nixlore.dev>
References: <535860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535860/commits/71592b6f1bf02a4f9021a4883b7ea933f49d0417
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very similar to how the aliases.nix overlay can be removed to
prevent usage of them in Nixpkgs itself, but this config attribute
allows preventing use of other existing attributes in Nixpkgs.

Needed for a follow-up commit.

---

Only the option itself is backported, not its implementation.

(cherry picked from commit 7cc4d7dea8843ae0176e465f333587e0b657b042)
---
 pkgs/top-level/config.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index a240a8294078..40f735e714a2 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -51,6 +51,38 @@ let
       internal = true;
     };
 
+    attrPathsDisallowedForInternalUse = mkOption {
+      type = types.listOf (
+        types.submodule {
+          options.attrPath = lib.mkOption {
+            type = types.listOf types.str;
+            description = ''
+              Attribute path to disallow.
+              This option has no effect on 25.11.
+            '';
+          };
+          options.reason = lib.mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = /* because */ "it's dangerous.";
+            description = ''
+              Reason for it being disallowed.
+              This option has no effect on 25.11.
+            '';
+          };
+        }
+      );
+      internal = true;
+      default = [ ];
+      description = ''
+        List of attribute paths that may not be used by other packages in Nixpkgs.
+
+        Should usually only be defined by Nixpkgs CI.
+
+        This option has no effect on 25.11.
+      '';
+    };
+
     # Config options
 
     warnUndeclaredOptions = mkOption {
