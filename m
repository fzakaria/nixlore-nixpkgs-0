From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] contracts: add option to declare behavior tests
Date: Sun, 10 Aug 2025 13:48:05 +0000
Message-ID: <432529.patch.f8ca2c58e0f8@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/f8ca2c58e0f814996a2c9eb1612cb08e11fcd29c
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/contracts/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
index 69d1c4a7def2..7d92f245fb04 100644
--- a/nixos/modules/contracts/default.nix
+++ b/nixos/modules/contracts/default.nix
@@ -2,7 +2,9 @@
 let
   inherit (lib) mkOption;
   inherit (lib.types)
+    attrs
     lazyAttrsOf
+    functionTo
     submodule
     listOf
     str
@@ -24,6 +26,9 @@ in
       To use the `<name>` contract, declare an option with either the
       `config.contracts.<name>.consumer` or `config.contracts.<name>.provider`
       type.
+
+      The `behaviorTest` option is used to ensure all `provider` of a contract
+      behave the same way.
     '';
     type = lazyAttrsOf (
       submodule (interface: {
@@ -144,6 +149,12 @@ in
                 };
               };
             });
+            behaviorTest = mkOption {
+              # The type should be more precise of course.
+              # There should actually be a NixOSTest type.
+              # And we can probably do something fancy with the `input` and `output` deferred modules.
+              type = functionTo attrs;
+            };
           };
         };
       })
