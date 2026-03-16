From: "Oli" <oli@olillin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-posh: 29.1.0 -> 29.9.0
Date: Mon, 16 Mar 2026 12:55:55 +0000
Message-ID: <500394.patch.fef32a0332c2@nixpkgs.nixlore.dev>
In-Reply-To: <500394@nixpkgs.nixlore.dev>
References: <500394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500394/commits/fef32a0332c259e616988acb3f226d61b4ab8620
X-GitHub-Login: olillin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-posh/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index 1034cec4f0e7..ce6a56d4c111 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -1,21 +1,22 @@
 {
   lib,
-  buildGoModule,
+  # Required version by go.mod. buildGoModule is at 125 at time of writing.
+  buildGo126Module,
   fetchFromGitHub,
   nix-update-script,
 }:
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "oh-my-posh";
-  version = "29.1.0";
+  version = "29.9.0";
 
   src = fetchFromGitHub {
     owner = "jandedobbeleer";
     repo = "oh-my-posh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gbb/ZVd3oNABw8Hjeht//bPdLVQnWtEtAkvYudGqMTs=";
+    hash = "sha256-F80vnUm7/F16ucQ0UqZPjSmwR2c1uo5boNqlWQj2H3g=";
   };
 
-  vendorHash = "sha256-75buRo7DNq4gzY+66NEVSI1XOJdgckqzHoDwraUmEAw=";
+  vendorHash = "sha256-EIaM2AbTuNwkNCWyBaRxB7ZTvHzSVZ8c9+N7KAUU/xU=";
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
