From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tdf: unvendor brotli
Date: Tue, 03 Nov 2026 11:57:41 +0000
Message-ID: <582656.patch.84af7271def8@nixpkgs.nixlore.dev>
In-Reply-To: <582656@nixpkgs.nixlore.dev>
References: <582656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582656/commits/84af7271def8a1df942b0e6470f93bf6a35870be
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdf/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index e5c10f0bcf8d..1c804924a41f 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   cairo,
+  brotli,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -30,8 +31,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     rustPlatform.bindgenHook
     cairo
+    brotli
   ];
 
+  env.CARGO_FEATURE_SYS_LIB_BROTLI = "1";
+
   # Tests depend on cpuprofiler, which is not packaged in nixpkgs
   doCheck = false;
 
