From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/56] testing/run: remove lazyDerivation
Date: Tue, 22 Jul 2025 00:23:16 +0000
Message-ID: <427276.patch.7058480a9591@nixpkgs.nixlore.dev>
In-Reply-To: <427276@nixpkgs.nixlore.dev>
References: <427276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427276/commits/7058480a9591503f9dc06b70e7cd480ef0cb2a4b
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we need things like __noChroot
---
 nixos/lib/testing/run.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 4ea0b1e9a034..cccc0a6fb034 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -42,7 +42,7 @@ in
     };
   };
 
-  config = {
+  config = rec {
     rawTestDerivation = hostPkgs.stdenv.mkDerivation {
       name = "vm-test-run-${config.name}";
 
@@ -64,11 +64,8 @@ in
 
       meta = config.meta;
     };
-    test = lib.lazyDerivation {
-      # lazyDerivation improves performance when only passthru items and/or meta are used.
-      derivation = config.rawTestDerivation;
-      inherit (config) passthru meta;
-    };
+
+    test = rawTestDerivation;
 
     # useful for inspection (debugging / exploration)
     passthru.config = config;
