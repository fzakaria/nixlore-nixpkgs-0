From: "Marin" <git@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-tpm: remove swtpm from nativeCheckInputs
Date: Mon, 26 Jan 2026 20:26:05 +0000
Message-ID: <484138.patch.25d300e9f8f9@nixpkgs.nixlore.dev>
In-Reply-To: <484138@nixpkgs.nixlore.dev>
References: <484138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484138/commits/25d300e9f8f92e935c6f85f51fb5e4249a983432
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swtpm shouldn't be needed after age-plugin-tpm v1.0.0.
---
 pkgs/by-name/ag/age-plugin-tpm/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
index 38af494ca43e..409b7af74443 100644
--- a/pkgs/by-name/ag/age-plugin-tpm/package.nix
+++ b/pkgs/by-name/ag/age-plugin-tpm/package.nix
@@ -4,7 +4,6 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
-  swtpm,
   openssl,
   age,
   versionCheckHook,
@@ -27,7 +26,6 @@ buildGoModule rec {
 
   nativeCheckInputs = [
     age
-    swtpm
   ];
   nativeInstallCheckInputs = [ versionCheckHook ];
 
