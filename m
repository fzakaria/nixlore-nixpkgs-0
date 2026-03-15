From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] msbuild-structured-log-viewer: remove no longer necessary autoPatchelfHook
Date: Sun, 15 Mar 2026 13:12:48 +0000
Message-ID: <500060.patch.40377baef631@nixpkgs.nixlore.dev>
In-Reply-To: <500060@nixpkgs.nixlore.dev>
References: <500060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500060/commits/40377baef631b426bc786ead5d02ae7bafbf5f6a
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ms/msbuild-structured-log-viewer/package.nix     | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
index 9b37e702429c..6d8a48728159 100644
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
@@ -32,17 +28,9 @@ buildDotnetModule (finalAttrs: {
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
