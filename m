From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] msbuild-structured-log-viewer: remove no longer necessary autoPatchelfHook
Date: Mon, 16 Mar 2026 22:35:20 +0000
Message-ID: <500537.patch.6468fa9b976a@nixpkgs.nixlore.dev>
In-Reply-To: <500537@nixpkgs.nixlore.dev>
References: <500537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500537/commits/6468fa9b976a928eaee3d98420ded9d82efcdf21
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 40377baef631b426bc786ead5d02ae7bafbf5f6a)
---
 .../ms/msbuild-structured-log-viewer/package.nix     | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
index b7715c6c05f5..0e0431a514e2 100644
--- a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
+++ b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
@@ -4,11 +4,7 @@
   buildDotnetModule,
   fetchFromGitHub,
   dotnetCorePackages,
-  autoPatchelfHook,
   copyDesktopItems,
-  icu,
-  openssl,
-  libkrb5,
   makeDesktopItem,
   nix-update-script,
 }:
@@ -30,17 +26,9 @@ buildDotnetModule (finalAttrs: {
   nugetDeps = ./deps.json;
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    autoPatchelfHook
     copyDesktopItems
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    stdenv.cc.cc.lib
-    icu
-    openssl
-    libkrb5
-  ];
-
   dontDotnetFixup = true;
 
   postFixup = ''
