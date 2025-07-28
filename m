From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ripasso-cursive: switch to `finalAttrs` pattern
Date: Mon, 28 Jul 2025 16:23:30 +0000
Message-ID: <429128.patch.f2e2e99ef4aa@nixpkgs.nixlore.dev>
In-Reply-To: <429128@nixpkgs.nixlore.dev>
References: <429128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429128/commits/f2e2e99ef4aa5d2a70ca12cd8bf27d2e91d01b83
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripasso-cursive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index 76ff51e97c61..482d62fdfc58 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -19,14 +19,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.7.0";
   pname = "ripasso-cursive";
 
   src = fetchFromGitHub {
     owner = "cortex";
     repo = "ripasso";
-    tag = "release-${version}";
+    tag = "release-${finalAttrs.version}";
     hash = "sha256-j98X/+UTea4lCtFfMpClnfcKlvxm4DpOujLc0xc3VUY=";
   };
 
@@ -81,4 +81,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ sgo ];
     platforms = lib.platforms.unix;
   };
-}
+})
