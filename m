From: "Robert W. Pearce" <me@robertwpearce.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashcards: 0.1.3 -> 0.2.0
Date: Sat, 26 Sep 2026 04:36:48 +0000
Message-ID: <567054.patch.720dc99755f9@nixpkgs.nixlore.dev>
In-Reply-To: <567054@nixpkgs.nixlore.dev>
References: <567054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567054/commits/720dc99755f90e5442ee33fe7766dced72aff2b1
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rpearce/bashcards/blob/v0.2.0/CHANGELOG.md

0.2.0 fixes every deck ending after its first card on bash 5.2 and
newer. The man page moved from section 8 to section 1, so it's
installed with installManPage now.

Also adds bashNonInteractive to buildInputs, so patchShebangs has an
explicit host bash, and checks the version with versionCheckHook.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ba/bashcards/package.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ba/bashcards/package.nix b/pkgs/by-name/ba/bashcards/package.nix
index 643ba4ebd692..ebb905c9acf0 100644
--- a/pkgs/by-name/ba/bashcards/package.nix
+++ b/pkgs/by-name/ba/bashcards/package.nix
@@ -2,29 +2,43 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
+  installShellFiles,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bashcards";
-  version = "0.1.3";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "rpearce";
     repo = "bashcards";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1rpqrh0022sbrjvd55a0jvpdqhhka5msf8dsz6adbbmxy3xzgdid";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WKqXX3+E5zZ5zYlfUT8q7VF8MFi8zCVH/pc6BPLX5v8=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+  buildInputs = [ bashNonInteractive ];
+
   dontBuild = true;
+
   installPhase = ''
-    mkdir -p $out/bin $out/share/man/man8
-    cp bashcards.8 $out/share/man/man8/
-    cp bashcards $out/bin/
+    runHook preInstall
+
+    install -Dm755 bashcards -t "$out/bin"
+    installManPage bashcards.1
+
+    runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Practice flashcards in bash";
     homepage = "https://github.com/rpearce/bashcards/";
+    changelog = "https://github.com/rpearce/bashcards/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ rpearce ];
     platforms = lib.platforms.all;
