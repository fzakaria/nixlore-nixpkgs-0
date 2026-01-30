From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] contract: init underlying module
Date: Fri, 30 Jan 2026 20:04:47 +0000
Message-ID: <485453.patch.ca00371aeb52@nixpkgs.nixlore.dev>
In-Reply-To: <485453@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453/commits/ca00371aeb52908ae5d754cca87b37b912ff5bb8
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/contracts/default.nix | 46 +++++++++++++++++++++++++++++++++++++++
 lib/default.nix           |  3 +++
 2 files changed, 49 insertions(+)
 create mode 100644 lib/contracts/default.nix

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
new file mode 100644
index 000000000000..62413651c69c
--- /dev/null
+++ b/lib/contracts/default.nix
@@ -0,0 +1,46 @@
+{ lib }:
+let
+  inherit (lib) optionalAttrs;
+
+  mkContractFunctions =
+    {
+      mkConsumerOptions,
+      mkProviderOptions,
+    }:
+    {
+      mkConsumer = inputDefaults: {
+        input = mkConsumerOptions inputDefaults;
+
+        output = mkProviderOptions { };
+      };
+
+      mkProvider =
+        {
+          outputDefaults ? { },
+          providerOptions ? { },
+        }:
+        {
+          input = mkConsumerOptions { };
+        }
+        // optionalAttrs (outputDefaults != { }) {
+          output = mkProviderOptions outputDefaults;
+        }
+        // optionalAttrs (providerOptions != { }) {
+          inherit providerOptions;
+        };
+    };
+
+  importContract =
+    module:
+    let
+      importedModule = import module { inherit lib; };
+    in
+    mkContractFunctions {
+      inherit (importedModule) mkConsumerOptions mkProviderOptions;
+    }
+    // {
+      inherit (importedModule) behaviorTest;
+    };
+in
+{
+}
diff --git a/lib/default.nix b/lib/default.nix
index 044277fa24f5..7110df43f8ec 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -72,6 +72,9 @@ let
       options = callLibs ./options.nix;
       types = callLibs ./types.nix;
 
+      # contracts
+      contracts = callLibs ./contracts;
+
       # constants
       licenses = callLibs ./licenses.nix;
       sourceTypes = callLibs ./source-types.nix;
