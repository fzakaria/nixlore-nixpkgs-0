From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-xet: fix vendored system deps
Date: Tue, 06 Oct 2026 19:51:48 +0000
Message-ID: <571004.patch.71c2b7d33bc9@nixpkgs.nixlore.dev>
In-Reply-To: <571004@nixpkgs.nixlore.dev>
References: <571004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571004/commits/71c2b7d33bc9e7dc7ccb253cd23f07d095557e13
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gi/git-xet/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gi/git-xet/package.nix b/pkgs/by-name/gi/git-xet/package.nix
index d5f49491415a..31c6286f3193 100644
--- a/pkgs/by-name/gi/git-xet/package.nix
+++ b/pkgs/by-name/gi/git-xet/package.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   versionCheckHook,
   pkg-config,
+  libgit2,
   openssl,
   zlib,
   gitMinimal,
@@ -25,11 +26,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-2f2lLSYcvllIKvyMlT5hphhkb0QY70wdTvncC1Lf4NI=";
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   nativeBuildInputs = [
     pkg-config
   ];
 
   buildInputs = [
+    libgit2
     openssl
     zlib
   ];
