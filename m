From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-llvm.unified-runtime: modernize
Date: Sun, 29 Nov 2026 05:43:29 +0000
Message-ID: <594896.patch.277f935d7541@nixpkgs.nixlore.dev>
In-Reply-To: <594896@nixpkgs.nixlore.dev>
References: <594896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594896/commits/277f935d754103c354bafbc4ce289fd224f95e1b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/in/intel-llvm/unified-runtime.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intel-llvm/unified-runtime.nix b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
index 155cbd0073a0..c52218f2609a 100644
--- a/pkgs/by-name/in/intel-llvm/unified-runtime.nix
+++ b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
@@ -71,6 +71,9 @@ stdenv.mkDerivation (finalAttrs: {
   name = "unified-runtime";
   version = "0.12.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = intel-llvm-src;
   sourceRoot = "source/unified-runtime";
 
@@ -105,8 +108,9 @@ stdenv.mkDerivation (finalAttrs: {
     intel-compute-runtime
   ];
 
+  checkInputs = [ gtest ];
+
   nativeCheckInputs = [
-    gtest
     lit
     filecheck
   ];
