From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] opengist: add git to path
Date: Fri, 21 Aug 2026 16:55:27 +0000
Message-ID: <555141.patch.f8203eedd2c5@nixpkgs.nixlore.dev>
In-Reply-To: <555141@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141/commits/f8203eedd2c5aeacba661a0943266a32f2fd40a3
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opengist crashes on systems that doesn't have git installed.
---
 pkgs/by-name/op/opengist/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index 733ba7609610..828fb595ded6 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -6,8 +6,9 @@
   fetchFromGitHub,
   moreutils,
   jq,
-  git,
+  gitMinimal,
   writableTmpDirAsHomeHook,
+  makeWrapper,
 }:
 
 buildGoModule (finalAttrs: {
@@ -48,8 +49,12 @@ buildGoModule (finalAttrs: {
     "-X github.com/thomiceli/opengist/internal/config.OpengistVersion=v${finalAttrs.version}"
   ];
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
   nativeCheckInputs = [
-    git
+    gitMinimal
     writableTmpDirAsHomeHook
   ];
 
@@ -69,6 +74,15 @@ buildGoModule (finalAttrs: {
     cp -R ${finalAttrs.frontend}/public/assets public/
   '';
 
+  postInstall = ''
+    wrapProgram $out/bin/opengist \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          gitMinimal
+        ]
+      }
+  '';
+
   passthru = {
     inherit (finalAttrs) frontend;
     updateScript = ./update.sh;
