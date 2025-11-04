From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taizen: 0-unstable-2023-06-05 -> 0-unstable-2024-11-16
Date: Tue, 04 Nov 2025 12:09:39 +0000
Message-ID: <458443.patch.7c1ce1c246e3@nixpkgs.nixlore.dev>
In-Reply-To: <458443@nixpkgs.nixlore.dev>
References: <458443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458443/commits/7c1ce1c246e343007f3f5c5b0da3cec77d192b7d
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taizen/package.nix | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ta/taizen/package.nix b/pkgs/by-name/ta/taizen/package.nix
index 313371f41073..620ad52f3167 100644
--- a/pkgs/by-name/ta/taizen/package.nix
+++ b/pkgs/by-name/ta/taizen/package.nix
@@ -8,26 +8,17 @@
   openssl,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "taizen";
-  version = "0-unstable-2023-06-05";
+  version = "0-unstable-2024-11-16";
 
   src = fetchFromGitHub {
     owner = "oppiliappan";
     repo = "taizen";
-    rev = "5486cd4f4c5aa4e0abbcee180ad2ec22839abd31";
-    hash = "sha256-pGcD3+3Ds3U8NuNySaDnz0zzAvZlSDte1jRPdM5qrZA=";
+    rev = "e57f10845d32d51e78c5bbadf9c40780a0fa2481";
+    hash = "sha256-5XLRANBRtT8LyyS4EhKgZS+Hc3xFg/+N3rZJTVvVrpo=";
   };
 
-  cargoPatches = [
-    # update cargo dependencies upstreamed: https://github.com/oppiliappan/taizen/pull/27
-    (fetchpatch2 {
-      name = "update-cargo-lock.patch";
-      url = "https://github.com/oppiliappan/taizen/commit/104a1663268623e9ded45afaf2fe98c9c42b7b21.patch";
-      hash = "sha256-ujsr7MjZWEu+2mijVH1aqtTJXKZC4m5vl73Jre9XHbU=";
-    })
-  ];
-
   cargoHash = "sha256-kK9na2Pk3Hl4TYYVVUfeBv6DDDkrD7mIv7eVHXkS5QY=";
 
   nativeBuildInputs = [ pkg-config ];
@@ -37,11 +28,11 @@ rustPlatform.buildRustPackage {
     openssl
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Curses-based mediawiki browser";
     homepage = "https://github.com/oppiliappan/taizen";
-    license = licenses.mit;
     maintainers = [ ];
+    license = lib.licenses.mit;
     mainProgram = "taizen";
   };
-}
+})
