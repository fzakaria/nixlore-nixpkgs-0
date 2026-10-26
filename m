From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] senv: do not compile packages for tests to then not run any at all
Date: Mon, 26 Oct 2026 15:51:40 +0000
Message-ID: <579288.patch.ce0f0814553a@nixpkgs.nixlore.dev>
In-Reply-To: <579288@nixpkgs.nixlore.dev>
References: <579288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579288/commits/ce0f0814553a1f887e57e1a8724d5748394f0e9a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/senv/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/senv/package.nix b/pkgs/by-name/se/senv/package.nix
index 0ab9db48c73a..f1daaf4978b4 100644
--- a/pkgs/by-name/se/senv/package.nix
+++ b/pkgs/by-name/se/senv/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
 }:
@@ -20,6 +19,9 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
+  # Tests exist under pkg, but not in the selected subPackages
+  doCheck = false;
+
   meta = {
     description = "Friends don't let friends leak secrets on their terminal window";
     homepage = "https://github.com/SpectralOps/senv";
