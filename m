From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmlindent: 0.2.17 -> 0.2.18
Date: Tue, 24 Nov 2026 18:11:54 +0000
Message-ID: <592665.patch.43d2fc6e631f@nixpkgs.nixlore.dev>
In-Reply-To: <592665@nixpkgs.nixlore.dev>
References: <592665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592665/commits/43d2fc6e631fdfd7048026008518f4405893e368
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/xm/xmlindent/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xm/xmlindent/package.nix b/pkgs/by-name/xm/xmlindent/package.nix
index e5d6d5f9dc5b..44496dd3a889 100644
--- a/pkgs/by-name/xm/xmlindent/package.nix
+++ b/pkgs/by-name/xm/xmlindent/package.nix
@@ -1,29 +1,40 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   flex,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmlindent";
-  version = "0.2.17";
+  version = "0.2.18";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/project/xmlindent/xmlindent/${finalAttrs.version}/xmlindent-${finalAttrs.version}.tar.gz";
-    sha256 = "0k15rxh51a5r4bvfm6c4syxls8al96cx60a9mn6pn24nns3nh3rs";
+  src = fetchFromGitHub {
+    owner = "penberg";
+    repo = "xmlindent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cYMHgi1TqMBzt/jqwPgwwFwE1UWvg8LaaKDvgAVg5Uo=";
   };
 
   buildInputs = [ flex ];
 
   preConfigure = ''
-    substituteInPlace Makefile --replace "PREFIX=/usr/local" "PREFIX=$out"
+    substituteInPlace Makefile --replace-fail "PREFIX=/usr/local" "PREFIX=$out"
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "XML stream reformatter";
     mainProgram = "xmlindent";
     homepage = "https://xmlindent.sourceforge.net/";
+    changelog = "https://github.com/penberg/xmlindent/blob/v${finalAttrs.version}/ChangeLog";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ kamadorueda ];
