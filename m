From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/56] Revert "testing/run: remove lazyDerivation"
Date: Tue, 22 Jul 2025 00:24:07 +0000
Message-ID: <427276.patch.b04be5cb50d9@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/b04be5cb50d9b3733c37f5c24b8c1df0f931eb18
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7058480a9591503f9dc06b70e7cd480ef0cb2a4b.
---
 nixos/lib/testing/run.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index cccc0a6fb034..4ea0b1e9a034 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -42,7 +42,7 @@ in
     };
   };
 
-  config = rec {
+  config = {
     rawTestDerivation = hostPkgs.stdenv.mkDerivation {
       name = "vm-test-run-${config.name}";
 
@@ -64,8 +64,11 @@ in
 
       meta = config.meta;
     };
-
-    test = rawTestDerivation;
+    test = lib.lazyDerivation {
+      # lazyDerivation improves performance when only passthru items and/or meta are used.
+      derivation = config.rawTestDerivation;
+      inherit (config) passthru meta;
+    };
 
     # useful for inspection (debugging / exploration)
     passthru.config = config;
