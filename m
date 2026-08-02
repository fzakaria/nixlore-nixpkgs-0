From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: refactor to use finalAttrs
Date: Sun, 02 Aug 2026 17:02:45 +0000
Message-ID: <548481.patch.f16ec72dcc4f@nixpkgs.nixlore.dev>
In-Reply-To: <548481@nixpkgs.nixlore.dev>
References: <548481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548481/commits/f16ec72dcc4f0a1957582e6caccb7d9de17d2a8d
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tweak the config so it uses the new finalAttrs structure
and adding the `__structuredAttrs` and `strictDeps`.
---
 pkgs/by-name/ae/aerospace/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 77de9e2f1100..d509df442e33 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -6,19 +6,19 @@
   stdenv,
   versionCheckHook,
 }:
-
 let
   appName = "AeroSpace.app";
-  version = "0.21.3-Beta";
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "aerospace";
+  version = "0.21.3-Beta";
 
-  inherit version;
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchzip {
-    url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-JHXtF3IKUbge7z2cMBi4L9IruiByNPCIKugLe4ymvys=";
+    url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${finalAttrs.version}/AeroSpace-v${finalAttrs.version}.zip";
+    hash = "sha256-JHXtF3IKUbge7z2cMBi4L9IruiByNPCIKugLe4ymvys=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -58,4 +58,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ alexandru0-dev ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
-}
+})
