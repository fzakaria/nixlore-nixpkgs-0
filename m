From: "abc12345d" <44512722+abc12345d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerogramme: fix build with recent rustc
Date: Wed, 11 Nov 2026 18:27:17 +0000
Message-ID: <586842.patch.2fb1f3ed324d@nixpkgs.nixlore.dev>
In-Reply-To: <586842@nixpkgs.nixlore.dev>
References: <586842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586842/commits/2fb1f3ed324dfc63f6e1a8479bfcbdda693c8dad
X-GitHub-Login: abc12345d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted-by: Gemini 4 Argon
---
 pkgs/by-name/ae/aerogramme/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
index c1b952a2039c..f9af4d4146ec 100644
--- a/pkgs/by-name/ae/aerogramme/package.nix
+++ b/pkgs/by-name/ae/aerogramme/package.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   pkg-config,
   openssl,
+  libsodium,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -30,10 +31,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # get openssl-sys to use pkg-config
     OPENSSL_NO_VENDOR = true;
     RUSTC_BOOTSTRAP = true;
+    RUSTFLAGS = "--cfg=rustix_use_libc";
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    libsodium
+  ];
 
   passthru.updateScript = nix-update-script { };
 
