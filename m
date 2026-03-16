From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsign: Add update script
Date: Mon, 16 Mar 2026 21:53:30 +0000
Message-ID: <500527.patch.6abb725c76f6@nixpkgs.nixlore.dev>
In-Reply-To: <500527@nixpkgs.nixlore.dev>
References: <500527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500527/commits/6abb725c76f66a65b54a86bafe79d9ef1fb911d2
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsign/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
index fb76fb5a4982..98fe9214a442 100644
--- a/pkgs/by-name/zs/zsign/package.nix
+++ b/pkgs/by-name/zs/zsign/package.nix
@@ -5,6 +5,7 @@
   openssl,
   pkg-config,
   minizip,
+  nix-update-script,
   zlib,
   versionCheckHook,
 }:
@@ -50,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Cross-platform codesign alternative for iOS 12+";
     homepage = "https://github.com/zhlynn/zsign";
