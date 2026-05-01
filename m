From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] terminal-notifier: build from source
Date: Fri, 01 May 2026 02:57:05 +0000
Message-ID: <515280.patch.cb772b9e7c0b@nixpkgs.nixlore.dev>
In-Reply-To: <515280@nixpkgs.nixlore.dev>
References: <515280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515280/commits/cb772b9e7c0b1b3c86cf29ef02abade58df3fcae
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes running on pure aarch64-darwin, as the upstream release
binary is only x86_64-darwin.
---
 pkgs/by-name/te/terminal-notifier/package.nix | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index c121b7d10033..ecfea7c2fb1d 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -1,29 +1,46 @@
 {
-  fetchzip,
+  apple-sdk,
+  fetchFromGitHub,
+  ibtool,
   lib,
   makeBinaryWrapper,
   stdenv,
+  xcbuildHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "terminal-notifier";
   version = "2.0.0";
 
-  src = fetchzip {
-    url = "https://github.com/alloy/terminal-notifier/releases/download/${finalAttrs.version}/terminal-notifier-${finalAttrs.version}.zip";
-    hash = "sha256-YMFO/pg41FDXBrqdwpgxGkDUii5zfNp9ni5EKNImJT4=";
-    stripRoot = false;
+  src = fetchFromGitHub {
+    owner = "julienXX";
+    repo = "terminal-notifier";
+    tag = finalAttrs.version;
+    hash = "sha256-Hd9cI3R2nQK2deBb5CBYz4DTHAEcO4vzqtA5qZwa1Ao=";
   };
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeBuildInputs = [
+    ibtool
+    makeBinaryWrapper
+    xcbuildHook
+  ];
 
-  dontBuild = true;
+  buildInputs = [
+    apple-sdk
+  ];
+
+  xcbuildFlags = [
+    "-target"
+    "terminal-notifier"
+    "-configuration"
+    "Release"
+  ];
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/{Applications,bin}
-    cp -r terminal-notifier.app $out/Applications
+    cp -r Products/Release/terminal-notifier.app $out/Applications/
     makeWrapper \
       $out/Applications/terminal-notifier.app/Contents/MacOS/terminal-notifier \
       $out/bin/terminal-notifier \
