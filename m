From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] regreet: add update script
Date: Tue, 22 Jul 2025 19:14:10 +0000
Message-ID: <427540.patch.3f53712e6e17@nixpkgs.nixlore.dev>
In-Reply-To: <427540@nixpkgs.nixlore.dev>
References: <427540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427540/commits/3f53712e6e17e45c4db198118249e35d8d5a2efe
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regreet/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/regreet/package.nix b/pkgs/by-name/re/regreet/package.nix
index 580939bfda3e..0f673686620f 100644
--- a/pkgs/by-name/re/regreet/package.nix
+++ b/pkgs/by-name/re/regreet/package.nix
@@ -8,6 +8,7 @@
   gtk4,
   pango,
   librsvg,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -36,6 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     librsvg
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Clean and customizable greeter for greetd";
     homepage = "https://github.com/rharish101/ReGreet";
