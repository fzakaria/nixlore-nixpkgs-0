From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alcom: add missing aws-lc system library
Date: Sun, 08 Nov 2026 23:45:56 +0000
Message-ID: <585183.patch.a28e69be11e2@nixpkgs.nixlore.dev>
In-Reply-To: <585183@nixpkgs.nixlore.dev>
References: <585183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585183/commits/a28e69be11e26808de13b929d240264f150dd67a
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/al/alcom/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index 0bba99f70f15..ad33b614cac1 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -1,4 +1,5 @@
 {
+  aws-lc,
   cargo-about,
   cargo-tauri,
   fetchFromGitHub,
@@ -13,8 +14,8 @@
   pkg-config,
   rustPlatform,
   stdenv,
-  wrapGAppsHook4,
   webkitgtk_4_1,
+  wrapGAppsHook4,
 }:
 let
   subdir = "vrc-get-gui";
@@ -39,6 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
