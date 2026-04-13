From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imapsync: add versionCheckHook
Date: Mon, 13 Apr 2026 11:46:54 +0000
Message-ID: <509537.patch.95e1d6572aa0@nixpkgs.nixlore.dev>
In-Reply-To: <509537@nixpkgs.nixlore.dev>
References: <509537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509537/commits/95e1d6572aa0d66cab0dc266cc1ea3f804b3d1b2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapsync/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/im/imapsync/package.nix b/pkgs/by-name/im/imapsync/package.nix
index 6dc57db99845..089dc41b06e1 100644
--- a/pkgs/by-name/im/imapsync/package.nix
+++ b/pkgs/by-name/im/imapsync/package.nix
@@ -6,6 +6,7 @@
   perlPackages,
   stdenv,
   procps,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -74,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Mail folder synchronizer between IMAP servers";
     homepage = "https://imapsync.lamiral.info";
