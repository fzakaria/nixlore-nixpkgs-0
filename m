From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] haskellPackages: only override 'enableExternalInterpreter' when cross compiling
Date: Tue, 14 Oct 2025 11:15:54 +0000
Message-ID: <451928.patch.b31bbf3372a6@nixpkgs.nixlore.dev>
In-Reply-To: <451928@nixpkgs.nixlore.dev>
References: <451928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451928/commits/b31bbf3372a69ebc378750edafc9c7d935da5021
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-cross.nix      | 16 ++++++++++++++++
 .../haskell-modules/configuration-nix.nix        | 16 ----------------
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-cross.nix b/pkgs/development/haskell-modules/configuration-cross.nix
index 0e6229310bda..cc6242e0cc85 100644
--- a/pkgs/development/haskell-modules/configuration-cross.nix
+++ b/pkgs/development/haskell-modules/configuration-cross.nix
@@ -7,6 +7,22 @@ in
 with haskellLib;
 
 self: super: {
+  # Avoids a cycle by disabling use of the external interpreter by the packages that are dependencies of iserv-proxy
+  # These in particular can't rely on template haskell for cross-compilation anyway as they can't rely on iserv-proxy
+  inherit
+    (
+      let
+        noExternalInterpreter = overrideCabal {
+          enableExternalInterpreter = false;
+        };
+      in
+      lib.mapAttrs (_: noExternalInterpreter) { inherit (super) iserv-proxy libiserv network; }
+    )
+    iserv-proxy
+    libiserv
+    network
+    ;
+
   # qemu: uncaught target signal 4 (Illegal instruction) - core dumped
   th-expand-syns = dontCheck super.th-expand-syns;
 
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 0295b9c7fd43..b6bc5e9a37ef 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -2106,20 +2106,4 @@ builtins.intersectAttrs super {
   cpython = doJailbreak super.cpython;
 
   botan-bindings = super.botan-bindings.override { botan = pkgs.botan3; };
-
-  # Avoids a cycle by disabling use of the external interpreter by the packages that are dependencies of iserv-proxy
-  # These in particular can't rely on template haskell for cross-compilation anyway as they can't rely on iserv-proxy
-  inherit
-    (
-      let
-        noExternalInterpreter = overrideCabal {
-          enableExternalInterpreter = false;
-        };
-      in
-      lib.mapAttrs (_: noExternalInterpreter) { inherit (super) iserv-proxy libiserv network; }
-    )
-    iserv-proxy
-    libiserv
-    network
-    ;
 }
