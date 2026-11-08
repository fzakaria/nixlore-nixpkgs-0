From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rojo: force system libraries
Date: Sun, 08 Nov 2026 18:36:44 +0000
Message-ID: <585040.patch.d022f1bc5b04@nixpkgs.nixlore.dev>
In-Reply-To: <585040@nixpkgs.nixlore.dev>
References: <585040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585040/commits/d022f1bc5b04b39cc422c71fd3ca3b19a0567e8a
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rojo/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rojo/package.nix b/pkgs/by-name/ro/rojo/package.nix
index 98cf78e0907c..1a64990a43d0 100644
--- a/pkgs/by-name/ro/rojo/package.nix
+++ b/pkgs/by-name/ro/rojo/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  zstd,
   versionCheckHook,
   nix-update-script,
 }:
@@ -23,7 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-zp30mMv5n43iPccIx+oSP/T/za3mLP4+Nr4ZyQQnxbk=";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    zstd
+  ];
 
   # reqwest's native-tls-vendored feature flag uses vendored openssl. this disables that
   env.OPENSSL_NO_VENDOR = true;
