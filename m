From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_015/100]_haskellPackages.GlomeVec:_don=E2=80=99t_force_t?= =?utf-8?q?he_LLVM_backend?=
Date: Thu, 11 Sep 2025 17:06:37 +0000
Message-ID: <442100.patch.ca2df654a22c@nixpkgs.nixlore.dev>
In-Reply-To: <442100@nixpkgs.nixlore.dev>
References: <442100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442100/commits/ca2df654a22c8b01aaf1cda89c6e16933403c992
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index cf9dd3c715f5..88fe314bdffc 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -532,6 +532,14 @@ builtins.intersectAttrs super {
     '';
   }) super.spaceprobe;
 
+  # Forces the LLVM backend.
+  GlomeVec = overrideCabal (drv: {
+    postPatch = ''
+      substituteInPlace GlomeVec.cabal \
+        --replace-fail '-fllvm ' ""
+    '';
+  }) super.GlomeVec;
+
   # Tries to run GUI in tests
   leksah = dontCheck (
     overrideCabal (drv: {
