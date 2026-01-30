From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] contract for secrets: init
Date: Fri, 30 Jan 2026 20:04:48 +0000
Message-ID: <485453.patch.ab72ed6346c7@nixpkgs.nixlore.dev>
In-Reply-To: <485453@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453/commits/ab72ed6346c7b94dbac587208c6b5f803bece4ce
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/contracts/default.nix |  1 +
 lib/contracts/secrets.nix | 97 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 lib/contracts/secrets.nix

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
index 62413651c69c..8760cdce2e48 100644
--- a/lib/contracts/default.nix
+++ b/lib/contracts/default.nix
@@ -43,4 +43,5 @@ let
     };
 in
 {
+  secrets = importContract ./secrets.nix;
 }
diff --git a/lib/contracts/secrets.nix b/lib/contracts/secrets.nix
new file mode 100644
index 000000000000..eebc77f95255
--- /dev/null
+++ b/lib/contracts/secrets.nix
@@ -0,0 +1,97 @@
+{ lib }:
+let
+  inherit (lib) mkOption;
+  inherit (lib.types) listOf submodule str;
+in
+{
+  mkConsumerOptions =
+    {
+      mode ? "0400",
+      owner ? "root",
+      group ? "root",
+      restartUnits ? [ ],
+    }:
+    mkOption {
+      description = ''
+        Consumer part of the contract for secrets.
+      '';
+
+      default = { };
+
+      type = submodule {
+        options = {
+          mode = mkOption {
+            description = ''
+              Mode the secret file must have.
+            '';
+            type = str;
+            default = mode;
+          };
+
+          owner = mkOption {
+            description = ''
+              Linux user that must own the secret file.
+            '';
+            type = str;
+            default = owner;
+          };
+
+          group = mkOption {
+            description = ''
+              Linux group that must own the secret file.
+            '';
+            type = str;
+            default = group;
+          };
+
+          restartUnits = mkOption {
+            description = ''
+              Systemd units to restart after the secret is updated.
+            '';
+            type = listOf str;
+            default = restartUnits;
+          };
+        };
+      };
+    };
+
+  mkProviderOptions =
+    {
+      path ? null,
+    }:
+    mkOption {
+      description = ''
+        Providers part of the contract for secrets.
+      '';
+
+      default = { };
+
+      type = submodule {
+        options = {
+          path = mkOption (
+            {
+              type = lib.types.str;
+              description = ''
+                Path to the file containing the secret generated out of band.
+
+                This path will exist after deploying to a target host,
+                it is not available through the nix store.
+              '';
+            }
+            // (
+              if (path != null) then
+                {
+                  default = path;
+                }
+              else
+                {
+                  example = "/run/secrets/secret";
+                }
+            )
+          );
+        };
+      };
+    };
+
+  behaviorTest = import ./secrets/test.nix { inherit lib; };
+}
