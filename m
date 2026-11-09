From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brioche: add zstd and sqlite to inputs
Date: Mon, 09 Nov 2026 13:09:16 +0000
Message-ID: <585444.patch.b5a9964f8d47@nixpkgs.nixlore.dev>
In-Reply-To: <585444@nixpkgs.nixlore.dev>
References: <585444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585444/commits/b5a9964f8d4740390e8e11b25424c49fcc6215a1
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brioche/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brioche/package.nix b/pkgs/by-name/br/brioche/package.nix
index 526d752ba59f..6e208f8ddb57 100644
--- a/pkgs/by-name/br/brioche/package.nix
+++ b/pkgs/by-name/br/brioche/package.nix
@@ -10,10 +10,11 @@
     }
   ),
   openssl,
-  tzdata,
   versionCheckHook,
   _experimental-update-script-combinators,
   nix-update-script,
+  zstd,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -40,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    zstd
+    (lib.getDev sqlite)
   ];
 
   # Tests require network access and CA certificates, which are unavailable in the nix sandbox
