From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] is-fast: fix build with system sqlite and zstd
Date: Tue, 10 Nov 2026 15:57:26 +0000
Message-ID: <586201.patch.eba1405bbc21@nixpkgs.nixlore.dev>
In-Reply-To: <586201@nixpkgs.nixlore.dev>
References: <586201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586201/commits/eba1405bbc216c973aa3ae2d714c10dea8a58fac
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/is-fast/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/is-fast/package.nix b/pkgs/by-name/is/is-fast/package.nix
index 9eaeb5284714..3b80f7ca0b68 100644
--- a/pkgs/by-name/is/is-fast/package.nix
+++ b/pkgs/by-name/is/is-fast/package.nix
@@ -5,6 +5,8 @@
   stdenv,
   pkg-config,
   oniguruma,
+  sqlite,
+  zstd,
   writableTmpDirAsHomeHook,
   nix-update-script,
 }:
@@ -24,7 +26,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ oniguruma ];
+  buildInputs = [
+    oniguruma
+    sqlite
+    zstd
+  ];
 
   env = {
     OPENSSL_NO_VENDOR = true;
