From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tes3cmd: format with pedantix
Date: Thu, 05 Nov 2026 14:50:30 +0000
Message-ID: <583647.patch.6c88ee54a0d7@nixpkgs.nixlore.dev>
In-Reply-To: <583647@nixpkgs.nixlore.dev>
References: <583647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583647/commits/6c88ee54a0d7225d33ee2c98be43434536a2dedc
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tes3cmd/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/tes3cmd/package.nix b/pkgs/by-name/te/tes3cmd/package.nix
index 6b8338f4364e..44e9ddeab3da 100644
--- a/pkgs/by-name/te/tes3cmd/package.nix
+++ b/pkgs/by-name/te/tes3cmd/package.nix
@@ -1,8 +1,8 @@
 {
-  stdenvNoCC,
   lib,
-  perl,
   fetchFromGitHub,
+  perl,
+  stdenvNoCC,
   versionCheckHook,
 }:
 
@@ -17,8 +17,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-Ry05CAsdNkhlKSKOLiwcLhvz5wd2mEQKtR0sjy69+Ac=";
   };
 
-  strictDeps = true;
   __structuredAttrs = true;
+  strictDeps = true;
 
   buildInputs = [ perl ];
 
@@ -30,19 +30,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   preVersionCheck = ''
     version=${lib.toUpper finalAttrs.version}
   '';
 
   meta = {
     description = "Command line tool for examining and modifying plugins for the Elder Scrolls game Morrowind by Bethesda Softworks";
-    mainProgram = "tes3cmd";
     homepage = "https://github.com/john-moonsugar/tes3cmd";
     changelog = "https://github.com/john-moonsugar/tes3cmd/blob/${finalAttrs.src.tag}/ChangeLog";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ marius851000 ];
     platforms = lib.platforms.linux;
+    mainProgram = "tes3cmd";
   };
 })
