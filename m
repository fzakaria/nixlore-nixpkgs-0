From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] par2cmdline: modernize
Date: Thu, 20 Aug 2026 15:18:47 +0000
Message-ID: <554721.patch.fd6547ea46f5@nixpkgs.nixlore.dev>
In-Reply-To: <554721@nixpkgs.nixlore.dev>
References: <554721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554721/commits/fd6547ea46f58ca7a379e194ae805ac81424a0ef
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pa/par2cmdline/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/par2cmdline/package.nix b/pkgs/by-name/pa/par2cmdline/package.nix
index 320251d6df99..f7a2c6e4a725 100644
--- a/pkgs/by-name/pa/par2cmdline/package.nix
+++ b/pkgs/by-name/pa/par2cmdline/package.nix
@@ -3,21 +3,28 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "par2cmdline";
   version = "1.3.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Parchive";
     repo = "par2cmdline";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-TEWfkjyjqG5cRsVkckIoIo/+/LwhwH1GVivX6Dpvpxw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TEWfkjyjqG5cRsVkckIoIo/+/LwhwH1GVivX6Dpvpxw=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/Parchive/par2cmdline";
     description = "PAR 2.0 compatible file verification and repair tool";
@@ -26,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
       damage in data files and repair them if necessary. It can be used with
       any kind of file.
     '';
+    mainProgram = "par2";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ tallesCoelho ];
     platforms = lib.platforms.all;
