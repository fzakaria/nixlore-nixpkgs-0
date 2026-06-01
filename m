From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etlegacy-unwrapped: add `versionCheckHook`
Date: Mon, 01 Jun 2026 15:05:23 +0000
Message-ID: <526742.patch.2010248aece6@nixpkgs.nixlore.dev>
In-Reply-To: <526742@nixpkgs.nixlore.dev>
References: <526742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526742/commits/2010248aece6e7f406570de3581c3bb33aea6f69
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy-unwrapped/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index 1dfd0007a0fd..eacd38703062 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -19,6 +19,7 @@
   SDL2,
   sqlite,
   zlib,
+  versionCheckHook,
 }:
 let
   version = "2.84.0";
@@ -108,6 +109,9 @@ stdenv.mkDerivation {
     (lib.cmakeFeature "INSTALL_DEFAULT_BINDIR" "${placeholder "out"}/bin")
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "ET: Legacy is an open source project based on the code of Wolfenstein: Enemy Territory which was released in 2010 under the terms of the GPLv3 license";
     homepage = "https://etlegacy.com";
