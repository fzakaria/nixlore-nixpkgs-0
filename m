From: "eihqnh" <eihqnh@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sea-orm-cli: fix build with sys lib
Date: Mon, 09 Nov 2026 03:19:17 +0000
Message-ID: <585243.patch.e2409370ba71@nixpkgs.nixlore.dev>
In-Reply-To: <585243@nixpkgs.nixlore.dev>
References: <585243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585243/commits/e2409370ba719e357dbce548f659ebdcaf3a591e
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sea-orm-cli/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sea-orm-cli/package.nix b/pkgs/by-name/se/sea-orm-cli/package.nix
index 0b89f8ef6520..952b3f7efd6f 100644
--- a/pkgs/by-name/se/sea-orm-cli/package.nix
+++ b/pkgs/by-name/se/sea-orm-cli/package.nix
@@ -4,6 +4,7 @@
   fetchCrate,
   pkg-config,
   openssl,
+  sqlite,
   nix-update-script,
   versionCheckHook,
 }:
@@ -22,7 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    sqlite
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
