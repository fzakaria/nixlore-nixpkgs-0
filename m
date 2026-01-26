From: "Marin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-tpm: remove swtpm from nativeCheckInputs
Date: Mon, 26 Jan 2026 17:06:10 +0000
Message-ID: <484077.patch.edcc11f7388e@nixpkgs.nixlore.dev>
In-Reply-To: <484077@nixpkgs.nixlore.dev>
References: <484077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484077/commits/edcc11f7388e7a8237fdc9d8d647942960f3fb84
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swtpm shouldn't be needed after age-plugin-tpm v1.0.0.
---
 pkgs/by-name/ag/age-plugin-tpm/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
index 061ad37c157e..faf37ca1f2c3 100644
--- a/pkgs/by-name/ag/age-plugin-tpm/package.nix
+++ b/pkgs/by-name/ag/age-plugin-tpm/package.nix
@@ -4,7 +4,6 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
-  swtpm,
   openssl,
   age,
 }:
@@ -26,7 +25,6 @@ buildGoModule rec {
 
   nativeCheckInputs = [
     age
-    swtpm
   ];
 
   buildInputs = [
