From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarsnap: modernize
Date: Sun, 23 Aug 2026 03:00:45 +0000
Message-ID: <555596.patch.dce641a13801@nixpkgs.nixlore.dev>
In-Reply-To: <555596@nixpkgs.nixlore.dev>
References: <555596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555596/commits/dce641a138017a78157615743ed7ef70c2dc576c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ta/tarsnap/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tarsnap/package.nix b/pkgs/by-name/ta/tarsnap/package.nix
index 10a64fa7a591..075759b312a1 100644
--- a/pkgs/by-name/ta/tarsnap/package.nix
+++ b/pkgs/by-name/ta/tarsnap/package.nix
@@ -7,20 +7,24 @@
   e2fsprogs,
   bzip2,
   installShellFiles,
+  versionCheckHook,
 }:
 
 let
   zshCompletion = fetchurl {
     url = "https://gist.githubusercontent.com/thoughtpolice/daa9431044883d3896f6/raw/282360677007db9739e5bf229873d3b231eb303a/tarsnap.zsh";
-    sha256 = "0pawqwichzpz29rva7mh8lpx4zznnrh2rqyzzj6h7z98l0dxpair";
+    hash = "sha256-OarbG6Ao/QON/N/jLGC29n/SL0WwHrVzEv9+yCLHXF0=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tarsnap";
   version = "1.0.41";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://www.tarsnap.com/download/tarsnap-autoconf-${version}.tgz";
+    url = "https://www.tarsnap.com/download/tarsnap-autoconf-${finalAttrs.version}.tgz";
     hash = "sha256-vr2+Hm6RIzdVvrQu8LStvv2Vc0VSWPAJ+zMVVseZs9A=";
   };
 
@@ -58,6 +62,9 @@ stdenv.mkDerivation rec {
   ++ lib.optional stdenv.hostPlatform.isLinux e2fsprogs
   ++ lib.optional stdenv.hostPlatform.isDarwin bzip2;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Online backups for the truly paranoid";
     homepage = "http://www.tarsnap.com/";
@@ -69,4 +76,4 @@ stdenv.mkDerivation rec {
     ];
     mainProgram = "tarsnap";
   };
-}
+})
