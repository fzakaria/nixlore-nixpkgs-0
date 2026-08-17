From: "luytan" <luytan@khora.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cardwire: 0.12.0 -> 0.12.1
Date: Mon, 17 Aug 2026 13:02:02 +0000
Message-ID: <553650.patch.969baf96a455@nixpkgs.nixlore.dev>
In-Reply-To: <553650@nixpkgs.nixlore.dev>
References: <553650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553650/commits/969baf96a45586d0fd771670d7929aa728a52bd0
X-GitHub-Login: luytan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardwire/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cardwire/package.nix b/pkgs/by-name/ca/cardwire/package.nix
index f344cc629a79..45d0873cad7a 100644
--- a/pkgs/by-name/ca/cardwire/package.nix
+++ b/pkgs/by-name/ca/cardwire/package.nix
@@ -18,10 +18,11 @@
   libxcb,
   libglvnd,
   versionCheckHook,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cardwire";
-  version = "0.12.0";
+  version = "0.12.1";
 
   __structuredAttrs = true;
 
@@ -29,9 +30,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "opengamingcollective";
     repo = "cardwire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WuXFztiy6G2HYCu3KpKrjR8YCpcLePfGEZ+f71x1WnM=";
+    hash = "sha256-Jt8CxN99JSayN6UawAKEFrxU3wz5OiAFqYnBytLB1Xs=";
   };
-  cargoHash = "sha256-8eJSxL9RkHtbUxXuKPvyxhvSJD/0JeNaEM/oZf0n2Q4=";
+  cargoHash = "sha256-3wgdr9R5eY3BwdhzZ7LjlxHkJFRd2imqXIMlAszKvQY=";
 
   postPatch = ''
     # Workaround to build cardwire-ebpf, when RUSTC_BOOTSTRAP is set to 1
@@ -109,7 +110,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.tests.cardwire = nixosTests.cardwire;
+  passthru = {
+    tests.cardwire = nixosTests.cardwire;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "GPU manager for laptop and workstation";
