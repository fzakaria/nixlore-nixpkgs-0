From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] cfssl: fix build with system libs
Date: Wed, 25 Nov 2026 05:03:25 +0000
Message-ID: <592823.patch.0ca54e175176@nixpkgs.nixlore.dev>
In-Reply-To: <592823@nixpkgs.nixlore.dev>
References: <592823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592823/commits/0ca54e1751764da02cbcd776a949665e8f223d2b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cf/cfssl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cf/cfssl/package.nix b/pkgs/by-name/cf/cfssl/package.nix
index 4a14414cb6de..f705fd75b31a 100644
--- a/pkgs/by-name/cf/cfssl/package.nix
+++ b/pkgs/by-name/cf/cfssl/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  sqlite,
 }:
 
 buildGoModule (finalAttrs: {
@@ -29,6 +30,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
+  buildInputs = [ sqlite ];
+
   doCheck = false;
 
   ldflags = [
