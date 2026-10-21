From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] deutex: modernize
Date: Wed, 21 Oct 2026 22:11:49 +0000
Message-ID: <577059.patch.8918c2e4776f@nixpkgs.nixlore.dev>
In-Reply-To: <577059@nixpkgs.nixlore.dev>
References: <577059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577059/commits/8918c2e4776f5bcdb997d605a4250355beb68ae6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deutex/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/deutex/package.nix b/pkgs/by-name/de/deutex/package.nix
index fe9ca10b1028..7d4bd4be0ea5 100644
--- a/pkgs/by-name/de/deutex/package.nix
+++ b/pkgs/by-name/de/deutex/package.nix
@@ -1,16 +1,21 @@
 {
-  stdenv,
   lib,
-  autoreconfHook,
+  stdenv,
   fetchFromGitHub,
-  pkg-config,
+  autoreconfHook,
   libpng,
+  nix-update-script,
+  pkg-config,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "deutex";
   version = "5.2.3";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "Doom-Utils";
     repo = "deutex";
@@ -27,16 +32,22 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Command-line tool to create and modify WAD files for games built on the original Doom engine";
     homepage = "https://github.com/Doom-Utils/deutex";
+    changelog = "https://github.com/Doom-Utils/deutex/blob/${finalAttrs.src.tag}/NEWS.adoc";
     license = with lib.licenses; [
       gpl2Plus
       hpnd
       lgpl21Plus
     ];
     maintainers = with lib.maintainers; [ thetaoofsu ];
-    mainProgram = "deutex";
     platforms = lib.platforms.unix;
+    mainProgram = "deutex";
   };
 })
