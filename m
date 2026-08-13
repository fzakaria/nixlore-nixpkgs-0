From: "Carmine Paolino" <carmine@paolino.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hyprmoncfg: 1.9.1 -> 1.16.1
Date: Thu, 13 Aug 2026 09:29:13 +0000
Message-ID: <552223.patch.d71feb224ef9@nixpkgs.nixlore.dev>
In-Reply-To: <552223@nixpkgs.nixlore.dev>
References: <552223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552223/commits/d71feb224ef98bb1a6d9ed039c3ff9072d77f183
X-GitHub-Login: crmne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/hy/hyprmoncfg/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
index 7730ad03e6ef..fff5ef29aa40 100644
--- a/pkgs/by-name/hy/hyprmoncfg/package.nix
+++ b/pkgs/by-name/hy/hyprmoncfg/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "hyprmoncfg";
-  version = "1.9.1";
+  version = "1.16.1";
 
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ buildGoModule (finalAttrs: {
     owner = "crmne";
     repo = "hyprmoncfg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LCZ1F30Ix4NnWYPI3WkL03jke9XW1cB5CWxmVSrdYYI=";
+    hash = "sha256-7wyghP1S7vauC2yJozaEg8ZfPgUNdgtaI4vq5XcTqGE=";
   };
 
   vendorHash = "sha256-gQbjvdKtO0hCXrs9RnWo1s0YeHf5W9t+8AgS2ELXlPo=";
@@ -53,6 +53,8 @@ buildGoModule (finalAttrs: {
       --replace-fail '#!/bin/sh' '#!${lib.getExe bash}'
     substituteInPlace internal/hypr/client_test.go \
       --replace-fail '#!/usr/bin/env bash' '#!${lib.getExe bash}'
+    substituteInPlace internal/omarchywatch/owner_test.go \
+      --replace-fail '#!/bin/sh' '#!${lib.getExe bash}'
   '';
 
   preCheck = ''
@@ -62,6 +64,8 @@ buildGoModule (finalAttrs: {
   postInstall = ''
     install -Dm644 packaging/applications/hyprmoncfg.desktop \
       $out/share/applications/hyprmoncfg.desktop
+    install -Dm644 packaging/applications/hyprmoncfg-omarchy.desktop \
+      $out/share/applications/hyprmoncfg-omarchy.desktop
     install -Dm644 packaging/icons/hyprmoncfg.svg \
       $out/share/icons/hicolor/scalable/apps/hyprmoncfg.svg
     substituteInPlace packaging/systemd/hyprmoncfgd.service \
