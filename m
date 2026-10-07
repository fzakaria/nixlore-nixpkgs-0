From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wild-unwrapped: add Rust adapter test
Date: Wed, 07 Oct 2026 20:33:47 +0000
Message-ID: <571490.patch.e059e58aa3a4@nixpkgs.nixlore.dev>
In-Reply-To: <571490@nixpkgs.nixlore.dev>
References: <571490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571490/commits/e059e58aa3a499c86556e32dc392e2e8d5a7928b
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wild-unwrapped/adapterTest.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix b/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
index 74b61d82632e..d9254d1fda94 100644
--- a/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
+++ b/pkgs/by-name/wi/wild-unwrapped/adapterTest.nix
@@ -13,6 +13,10 @@
   lld,
   clang-tools,
   useWildLinker,
+  makeRustPlatform,
+  rustc,
+  cargo,
+  fd,
   hello,
   taplo,
 }:
@@ -153,4 +157,14 @@ in
       stdenv = useWildLinker clangStdenv;
     })
   );
+
+  # Test the adapter works with a Rust package
+  adapter-rust = helloTest "adapter-rust" (
+    fd.override (_: {
+      rustPlatform = makeRustPlatform {
+        inherit rustc cargo;
+        stdenv = useWildLinker stdenv;
+      };
+    })
+  );
 }
