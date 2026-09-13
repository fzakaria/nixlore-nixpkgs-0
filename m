From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] murmure: pin to pnpm 11
Date: Sun, 13 Sep 2026 16:01:13 +0000
Message-ID: <562930.patch.4492d4f7303f@nixpkgs.nixlore.dev>
In-Reply-To: <562930@nixpkgs.nixlore.dev>
References: <562930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562930/commits/4492d4f7303f43b836854fcf64176d8aaef37ab0
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/murmure/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/murmure/package.nix b/pkgs/by-name/mu/murmure/package.nix
index 0b3f78e5135f..054aba92b957 100644
--- a/pkgs/by-name/mu/murmure/package.nix
+++ b/pkgs/by-name/mu/murmure/package.nix
@@ -13,7 +13,7 @@
   cargo-tauri,
   nodejs,
   pkg-config,
-  pnpm,
+  pnpm_11,
   pnpmConfigHook,
 
   # buildInputs
@@ -38,6 +38,8 @@
 }:
 
 let
+  pnpm = pnpm_11;
+
   parakeet-model = fetchzip {
     url = "https://github.com/Kieirra/murmure-model/releases/download/1.0.0/parakeet-tdt-0.6b-v3-int8.zip";
     hash = "sha256-rlV7mi5Y6qu/9jRWRPNBlABW8GxsvVAMCM6Ye2tVb2s=";
@@ -70,6 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       version
       src
       ;
+    inherit pnpm;
     fetcherVersion = 4;
     hash = "sha256-ixBGVKYAk1FYcAayvKKJMT5v3JLjSK17ds0mrBEj850=";
   };
