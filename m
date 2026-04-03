From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/30] lib/contracts: add `isInstance`
Date: Fri, 03 Apr 2026 16:53:43 +0000
Message-ID: <506343.patch.7fa7398f4ffe@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/7fa7398f4ffe0d1931a641997358c053476e584e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `lib.contract.isInstance`. It tells if a value is a contract, that is an attribute set with a `response`.
Use it when an option accepts a contract or a value without a contract, for example `types.oneOf [ types.path contractType ]`.

The stash module uses it in `secretPath` and for its `want` entries.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_016rruTfmDuCSj848uMGiiYW
---
 lib/contracts/default.nix                 | 32 ++++++++++++++++++++++-
 lib/tests/misc.nix                        | 17 ++++++++++++
 nixos/doc/manual/development/contracts.md |  1 +
 nixos/modules/services/web-apps/stash.nix | 12 ++++++---
 4 files changed, 57 insertions(+), 5 deletions(-)

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
index 33dbdfeb5f78..dd27dfc5669d 100644
--- a/lib/contracts/default.nix
+++ b/lib/contracts/default.nix
@@ -1,7 +1,37 @@
 # Functions and modules to use contracts.
 # The contract types are in `./definitions`.
-{ ... }:
+{ lib, ... }:
 {
   # Module that routes requests from consumers to providers.
   module = ./module.nix;
+
+  /**
+    Whether a value is a contract, that is an attribute set with a `response`.
+
+    Use it when an option accepts a contract or a value without a contract,
+    for example `types.oneOf [ types.path contractType ]`,
+    to find which of the two the user set.
+
+    # Type
+
+    ```
+    isInstance :: a -> bool
+    ```
+
+    # Inputs
+
+    `v`
+
+    : 1\. The value to test
+
+    # Example
+
+    ```nix
+    isInstance { response.path = "/run/secrets/a"; }
+    # => true
+    isInstance /run/secrets/a
+    # => false
+    ```
+  */
+  isInstance = v: lib.isAttrs v && v ? response;
 }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 643c3b0b8a25..b49bebcff7cc 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -5344,4 +5344,21 @@ runTests {
       ))
     ];
   };
+
+  testContractIsInstance = {
+    expr = map lib.contract.isInstance [
+      { response.path = "/run/secrets/a"; }
+      { request.owner = "a"; }
+      /run/secrets/a
+      "/run/secrets/a"
+      null
+    ];
+    expected = [
+      true
+      false
+      false
+      false
+      false
+    ];
+  };
 }
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 1ab357ea3bd3..7075efe945c6 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -46,6 +46,7 @@ In the example, the path of the secret file is `cfg.passwordFile.response.path`.
 
 A consumer can also accept a value without a contract, with `types.oneOf`.
 For example, `services.stash.passwordFile` also accepts a plain path, with `types.oneOf [ types.path contractType ]`.
+`lib.contract.isInstance` tells which of the two the user set: it is `true` for an attribute set with a `response`.
 
 ## Providers {#contracts-providers}
 
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 30087fbf87bf..1e07732d68a0 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -397,7 +397,7 @@ let
     ];
 
   # A secret option holds either a plain path or a file secrets contract.
-  secretPath = secret: if builtins.isAttrs secret then secret.response.path else secret;
+  secretPath = secret: if lib.contract.isInstance secret then secret.response.path else secret;
 in
 {
   meta = {
@@ -509,9 +509,13 @@ in
     # Send the request of each secret option that uses the contract to `want`.
     # The user sets the `response`, for example from `results`.
     contracts.fileSecrets.want = {
-      stash-passwordFile = mkIf (lib.isAttrs cfg.passwordFile) { inherit (cfg.passwordFile) request; };
-      stash-jwtSecretKey = mkIf (lib.isAttrs cfg.jwtSecretKey) { inherit (cfg.jwtSecretKey) request; };
-      stash-sessionStoreKey = mkIf (lib.isAttrs cfg.sessionStoreKey) {
+      stash-passwordFile = mkIf (lib.contract.isInstance cfg.passwordFile) {
+        inherit (cfg.passwordFile) request;
+      };
+      stash-jwtSecretKey = mkIf (lib.contract.isInstance cfg.jwtSecretKey) {
+        inherit (cfg.jwtSecretKey) request;
+      };
+      stash-sessionStoreKey = mkIf (lib.contract.isInstance cfg.sessionStoreKey) {
         inherit (cfg.sessionStoreKey) request;
       };
     };
