From: "Hadi Chokr" <hadichokr@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myman: fix license, use sourceforge mirror, enable wide-char support, add update script
Date: Sat, 10 Oct 2026 22:10:25 +0000
Message-ID: <572621.patch.93a57aadcb0c@nixpkgs.nixlore.dev>
In-Reply-To: <572621@nixpkgs.nixlore.dev>
References: <572621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572621/commits/93a57aadcb0cf39d1e700ed6662eafc6d9e7a110
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 325073a2da0a45d6872c43edae8a0841507ebf34)
---
 pkgs/by-name/my/myman/package.nix | 39 +++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/my/myman/package.nix b/pkgs/by-name/my/myman/package.nix
index 97f39fce714d..5baa056e6cd4 100644
--- a/pkgs/by-name/my/myman/package.nix
+++ b/pkgs/by-name/my/myman/package.nix
@@ -2,7 +2,12 @@
   lib,
   stdenv,
   fetchurl,
+  groff,
+  mandoc,
   ncurses,
+  nix-update-script,
+  util-linux,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -10,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.7.0";
 
   src = fetchurl {
-    url = "https://sourceforge.net/projects/myman/files/myman/myman-${finalAttrs.version}/myman-${finalAttrs.version}.tar.gz";
-    hash = "sha512-elJo+pqSdcjUa1fPcU6InCIVgaXL4Zs4jmpgI2Z/mUH3ZK9r5H+/HxGkMPFJ+/anoLtb4t2SsWwHAg+d6PyYtg==";
+    url = "mirror://sourceforge/myman/myman/myman-${finalAttrs.version}/myman-${finalAttrs.version}.tar.gz";
+    hash = "sha256-MalLLIlJo10Y7tNej2hYAfv+txQYo8Aer79xDOlaKSs=";
   };
 
   outputs = [
@@ -20,19 +25,33 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    groff
+    mandoc
+    util-linux
+  ];
   buildInputs = [ ncurses ];
 
-  configureFlags = [
-    "--with-xterm"
-    "--with-rxvt"
-    "--with-kterm"
-    "--with-ncurses"
+  configureFlags = [ "--with-ncursesw" ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-D_XOPEN_SOURCE=600"
+    "-D_GNU_SOURCE"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "Pacman clone with an ncurses and a 'graphic' interface";
-    homepage = "http://myman.sourceforge.net/";
-    license = lib.licenses.bsd3;
+    description = "Text-mode videogame inspired by Namco's Pac-Man";
+    homepage = "https://myman.sourceforge.io/";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ silverhadch ];
     platforms = lib.platforms.unix;
     mainProgram = "myman";
