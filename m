From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenvBootstrapTools: fix build by fetching pie fix commit
Date: Fri, 03 Oct 2025 12:12:21 +0000
Message-ID: <448220.patch.200b5eb08af1@nixpkgs.nixlore.dev>
In-Reply-To: <448220@nixpkgs.nixlore.dev>
References: <448220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448220/commits/200b5eb08af1d01145061e9c45bafa6d6db85f40
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

partially fixes https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3365441611

Co-authored-by: dramforever <dramforever@live.com>
---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 6a1507df734d..d9f968c84300 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -47,10 +47,21 @@ rec {
     '';
   };
 
-  bootGCC = pkgs.gcc.cc.override {
-    enableLTO = false;
-    isl = null;
-  };
+  bootGCC =
+    (pkgs.gcc.cc.override {
+      enableLTO = false;
+      isl = null;
+    }).overrideAttrs
+      (old: {
+        patches = old.patches or [ ] ++ [
+          (pkgs.fetchpatch {
+            # c++tools: Don't check --enable-default-pie.
+            # --enable-default-pie breaks bootstrap gcc otherwise, because libiberty.a is not found
+            url = "https://github.com/gcc-mirror/gcc/commit/3f1f99ef82a65d66e3aaa429bf4fb746b93da0db.patch";
+            hash = "sha256-wKVuwrW22gSN1woYFYxsyVk49oYmbogIN6FWbU8cVds=";
+          })
+        ];
+      });
 
   bootBinutils = pkgs.binutils.bintools.override {
     withAllTargets = false;
