From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] boxfort: use finalAttrs, remove with lib
Date: Sun, 26 Oct 2025 03:43:54 +0000
Message-ID: <455711.patch.1bc779beced7@nixpkgs.nixlore.dev>
In-Reply-To: <455711@nixpkgs.nixlore.dev>
References: <455711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455711/commits/1bc779beced7b4bd488b9ae86aaaac72734fe2fd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxfort/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/boxfort/package.nix b/pkgs/by-name/bo/boxfort/package.nix
index 3a3a3edf6e6b..7e6a73695eb7 100644
--- a/pkgs/by-name/bo/boxfort/package.nix
+++ b/pkgs/by-name/bo/boxfort/package.nix
@@ -9,14 +9,14 @@
   gitMinimal,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "boxfort";
   version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "Snaipe";
     repo = "BoxFort";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-fgX2Ilb01qa9myuz6yiC67WKeai2m/csncS6u5and3o=";
   };
 
@@ -51,4 +51,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.unix;
   };
-}
+})
