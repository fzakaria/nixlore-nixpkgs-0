From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sss_code: fix build on Linux
Date: Mon, 04 May 2026 14:59:59 +0000
Message-ID: <516538.patch.32f583385b1e@nixpkgs.nixlore.dev>
In-Reply-To: <516538@nixpkgs.nixlore.dev>
References: <516538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516538/commits/32f583385b1e2f664710d1f37556fa550759e89b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sss_code/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ss/sss_code/package.nix b/pkgs/by-name/ss/sss_code/package.nix
index f6ce8ff17619..b52af76b86df 100644
--- a/pkgs/by-name/ss/sss_code/package.nix
+++ b/pkgs/by-name/ss/sss_code/package.nix
@@ -4,6 +4,7 @@
   pkg-config,
   fontconfig,
   libiconv,
+  oniguruma,
   stdenv,
   libxcb,
   lib,
@@ -32,8 +33,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     fontconfig
     libxcb
+    oniguruma
   ];
 
+  env = {
+    RUSTONIG_SYSTEM_LIBONIG = true;
+  };
+
   doCheck = false;
 
   meta = {
