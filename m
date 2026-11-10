From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] porn-vault: fix build with system zstd
Date: Tue, 10 Nov 2026 20:27:40 +0000
Message-ID: <586371.patch.90eb3bd10b4d@nixpkgs.nixlore.dev>
In-Reply-To: <586371@nixpkgs.nixlore.dev>
References: <586371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586371/commits/90eb3bd10b4d0c854fe03037a82d3dfd00be56de
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/porn-vault/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
index 11f28905e80b..0e04efa43357 100644
--- a/pkgs/by-name/po/porn-vault/package.nix
+++ b/pkgs/by-name/po/porn-vault/package.nix
@@ -13,6 +13,7 @@
   openssl,
   pkg-config,
   makeWrapper,
+  zstd,
 }:
 let
   nodejs = nodejs_26;
@@ -51,6 +52,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
   ];
 
+  buildInputs = [ zstd ];
+
   prePnpmInstall = ''
     cd app
   '';
