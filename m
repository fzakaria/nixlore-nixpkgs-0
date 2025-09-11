From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] linuxKernel.kernels: use lib.makeAlias
Date: Thu, 11 Sep 2025 15:33:33 +0000
Message-ID: <442066.patch.9a9f61eca5ea@nixpkgs.nixlore.dev>
In-Reply-To: <442066@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066/commits/9a9f61eca5eadd0632515865004a66622d1e1fa8
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a scope, so the callPackage protection doesn't apply. Also,
since these aliases are defined in the `linuxKernel.kernels` attribute
set and not at the top-level, the inherited top-level aliases are not
protected against inclusion in callPackage either. For this to work,
these aliases would just need to be moved to the top-level instead.

However, evaluation with and without config.allowAliases will be the
same here, providing the same safety against actually using these
attributes. Also, of course, they have metadata.

This is mostly to show how a package set could use `lib.mkAlias` - it
will work the same in a proper scope.
---
 pkgs/top-level/linux-kernels.nix | 135 +++++++++++++++++++++++++------
 1 file changed, 110 insertions(+), 25 deletions(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d64f7f282c8e..b1ca6e045a7e 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -290,31 +290,116 @@ in
 
         linux_hardened = hardenedKernelFor packageAliases.linux_default.kernel { };
       }
-      // lib.optionalAttrs config.allowAliases {
-        linux_4_19 = throw "linux 4.19 was removed because it will reach its end of life within 24.11";
-        linux_6_9 = throw "linux 6.9 was removed because it has reached its end of life upstream";
-        linux_6_10 = throw "linux 6.10 was removed because it has reached its end of life upstream";
-        linux_6_11 = throw "linux 6.11 was removed because it has reached its end of life upstream";
-        linux_6_13 = throw "linux 6.13 was removed because it has reached its end of life upstream";
-        linux_6_14 = throw "linux 6.14 was removed because it has reached its end of life upstream";
-        linux_6_15 = throw "linux 6.15 was removed because it has reached its end of life upstream";
-
-        linux_5_10_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
-        linux_5_15_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
-        linux_6_1_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
-        linux_6_6_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
-
-        linux_4_19_hardened = throw "linux 4.19 was removed because it will reach its end of life within 24.11";
-        linux_5_4_hardened = throw "linux_5_4_hardened was removed because it was broken";
-        linux_6_9_hardened = throw "linux 6.9 was removed because it has reached its end of life upstream";
-        linux_6_10_hardened = throw "linux 6.10 was removed because it has reached its end of life upstream";
-        linux_6_11_hardened = throw "linux 6.11 was removed because it has reached its end of life upstream";
-        linux_6_13_hardened = throw "linux 6.13 was removed because it has reached its end of life upstream";
-        linux_6_14_hardened = throw "linux 6.14 was removed because it has reached its end of life upstream";
-        linux_6_15_hardened = throw "linux 6.15 was removed because it has reached its end of life upstream";
-
-        linux_ham = throw "linux_ham has been removed in favour of the standard kernel packages";
-      }
+      // (
+        let
+          aliases = {
+            linux_4_19 = {
+              type = "alias";
+              release = "25.11";
+              reason = "it will reach its end of life within 24.11";
+            };
+            linux_6_9 = {
+              type = "alias";
+              release = "25.11";
+              reason = "it has reached its end of life upstream";
+            };
+            linux_6_10 = {
+              type = "alias";
+              release = "25.11";
+              reason = "it has reached its end of life upstream";
+            };
+            linux_6_11 = {
+              type = "alias";
+              release = "25.11";
+              reason = "it has reached its end of life upstream";
+            };
+            linux_6_13 = {
+              type = "alias";
+              release = "25.11";
+              reason = "it has reached its end of life upstream";
+            };
+            linux_6_14 = {
+              type = "alias";
+              release = "25.11";
+              reason = "it has reached its end of life upstream";
+            };
+            linux_6_15 = {
+              type = "alias";
+              release = "25.11";
+              reason = "it has reached its end of life upstream";
+            };
+
+            linux_5_10_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux_hardened on nixpkgs only contains latest stable and latest LTS";
+            };
+            linux_5_15_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux_hardened on nixpkgs only contains latest stable and latest LTS";
+            };
+            linux_6_1_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux_hardened on nixpkgs only contains latest stable and latest LTS";
+            };
+            linux_6_6_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux_hardened on nixpkgs only contains latest stable and latest LTS";
+            };
+
+            linux_4_19_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux 4.19 was removed because it will reach its end of life within 24.11";
+            };
+            linux_5_4_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux_5_4_hardened was removed because it was broken";
+            };
+            linux_6_9_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux 6.9 was removed because it has reached its end of life upstream";
+            };
+            linux_6_10_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux 6.10 was removed because it has reached its end of life upstream";
+            };
+            linux_6_11_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux 6.11 was removed because it has reached its end of life upstream";
+            };
+            linux_6_13_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux 6.13 was removed because it has reached its end of life upstream";
+            };
+            linux_6_14_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux 6.14 was removed because it has reached its end of life upstream";
+            };
+            linux_6_15_hardened = {
+              type = "alias";
+              release = "25.11";
+              reason = "linux 6.15 was removed because it has reached its end of life upstream";
+            };
+
+            linux_ham = {
+              type = "alias";
+              release = "25.11";
+              reason = "in favour of the standard kernel packages";
+            };
+          };
+        in
+        (lib.mapAttrs (lib.makeAlias kernels) aliases) // { _isAlias = name: aliases ? ${name}; }
+      )
     )
   );
   /*
