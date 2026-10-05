From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imapfilter: add versionCheckHook
Date: Mon, 05 Oct 2026 13:53:12 +0000
Message-ID: <570522.patch.23fcaf6c06bc@nixpkgs.nixlore.dev>
In-Reply-To: <570522@nixpkgs.nixlore.dev>
References: <570522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570522/commits/23fcaf6c06bc648356d3806b4aa768f11ccb393b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imapfilter/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/im/imapfilter/package.nix b/pkgs/by-name/im/imapfilter/package.nix
index 75cbc58e468d..d06674779f4b 100644
--- a/pkgs/by-name/im/imapfilter/package.nix
+++ b/pkgs/by-name/im/imapfilter/package.nix
@@ -5,6 +5,7 @@
   openssl,
   lua5_5,
   pcre2,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
     lua5_5
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-V";
+
   meta = {
     homepage = "https://github.com/lefcha/imapfilter";
     description = "Mail filtering utility";
