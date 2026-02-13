From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkgs.rumno: use finalAttrs for tagged release
Date: Fri, 13 Feb 2026 07:32:10 +0000
Message-ID: <490033.patch.270e0d971503@nixpkgs.nixlore.dev>
In-Reply-To: <490033@nixpkgs.nixlore.dev>
References: <490033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490033/commits/270e0d9715036919bca0dc409819aee7968c56cc
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumno/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rumno/package.nix b/pkgs/by-name/ru/rumno/package.nix
index 908c1106b6bb..8a69ddced2df 100644
--- a/pkgs/by-name/ru/rumno/package.nix
+++ b/pkgs/by-name/ru/rumno/package.nix
@@ -15,14 +15,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumno";
   version = "0.1.3";
 
   src = fetchFromGitLab {
     owner = "ivanmalison";
     repo = "rumno";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-vR6+dNq0sdVtzdBL6GTzqAhl0fE6ulF6UCqIH1fSte4=";
   };
 
@@ -54,4 +54,4 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "rumno";
     platforms = lib.platforms.linux;
   };
-}
+})
