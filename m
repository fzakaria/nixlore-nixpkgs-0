From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chafa: use pkgConfigCheckHook
Date: Fri, 20 Nov 2026 21:13:01 +0000
Message-ID: <590998.patch.3624b8371306@nixpkgs.nixlore.dev>
In-Reply-To: <590998@nixpkgs.nixlore.dev>
References: <590998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590998/commits/3624b837130652b1cfa2786e946968fae6ea65fd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ch/chafa/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index 6b7e869e6c46..e9a129d435f7 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -17,6 +17,7 @@
   docbook_xml_dtd_412,
   docbook_xsl,
   glib,
+  pkgConfigCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -79,6 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
       --zsh tools/completions/zsh-completion.zsh
   '';
 
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "chafa" ];
+
   meta = {
     description = "Terminal graphics for the 21st century";
     homepage = "https://hpjansson.org/chafa/";
