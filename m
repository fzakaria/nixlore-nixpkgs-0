From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phrasendrescher: add versionCheckHook
Date: Sat, 02 May 2026 18:33:15 +0000
Message-ID: <515934.patch.52d7e1300a95@nixpkgs.nixlore.dev>
In-Reply-To: <515934@nixpkgs.nixlore.dev>
References: <515934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515934/commits/52d7e1300a9552081fb12a249daa44c68c79867f
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phrasendrescher/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ph/phrasendrescher/package.nix b/pkgs/by-name/ph/phrasendrescher/package.nix
index e73265c4f75b..ca4ddb61a791 100644
--- a/pkgs/by-name/ph/phrasendrescher/package.nix
+++ b/pkgs/by-name/ph/phrasendrescher/package.nix
@@ -5,6 +5,7 @@
   openssl,
   libssh2,
   gpgme,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--with-plugins" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-h";
+  doInstallCheck = true;
+
   meta = {
     description = "Modular and multi processing pass phrase cracking tool";
     homepage = "https://leidecker.info/projects/phrasendrescher/index.shtml";
