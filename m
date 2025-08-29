From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: fix cuda problem
Date: Fri, 29 Aug 2025 13:52:10 +0000
Message-ID: <438268.patch.59b5863c88ed@nixpkgs.nixlore.dev>
In-Reply-To: <438268@nixpkgs.nixlore.dev>
References: <438268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438268/commits/59b5863c88eda046baa3e134b8840f30e4c19671
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75680eab09c57a36c9e024f5d8eebb2f42825c34)
---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 7e0ba759d9d1..dc861b228d97 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -29,6 +29,7 @@
   cargo-expand,
   yq,
   callPackage,
+  addDriverRunpath,
 }:
 let
   flutterRustBridge = rustPlatform.buildRustPackage rec {
@@ -204,6 +205,7 @@ flutter.buildFlutterApplication rec {
   '';
 
   extraWrapProgramArgs = ''
+    --prefix LD_LIBRARY_PATH : ${addDriverRunpath.driverLink}/lib \
     --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
   '';
 
