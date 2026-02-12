From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] twitterBootstrap: refactor
Date: Thu, 12 Feb 2026 03:48:48 +0000
Message-ID: <489642.patch.7f1d955625ec@nixpkgs.nixlore.dev>
In-Reply-To: <489642@nixpkgs.nixlore.dev>
References: <489642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489642/commits/7f1d955625ec1ed035ce3110f5e2106787ea62e1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the output doesn't change
---
 pkgs/by-name/tw/twitterBootstrap/package.nix | 25 ++++----------------
 1 file changed, 4 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/tw/twitterBootstrap/package.nix b/pkgs/by-name/tw/twitterBootstrap/package.nix
index 9010034001a9..2736eac09470 100644
--- a/pkgs/by-name/tw/twitterBootstrap/package.nix
+++ b/pkgs/by-name/tw/twitterBootstrap/package.nix
@@ -1,30 +1,13 @@
 {
   lib,
-  stdenv,
-  fetchurl,
-  unzip,
+  fetchzip,
 }:
-
-stdenv.mkDerivation (finalAttrs: {
+fetchzip (finalAttrs: {
   pname = "bootstrap";
   version = "5.3.8";
 
-  src = fetchurl {
-    url = "https://github.com/twbs/bootstrap/releases/download/v${finalAttrs.version}/bootstrap-${finalAttrs.version}-dist.zip";
-    hash = "sha256-MljIc8vLHi2B9DdK/qLqZDfZ7ukHcEEHP9gd1XnFums=";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  dontBuild = true;
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -r * $out/
-
-    runHook postInstall
-  '';
+  url = "https://github.com/twbs/bootstrap/releases/download/v${finalAttrs.version}/bootstrap-${finalAttrs.version}-dist.zip";
+  hash = "sha256-StRhHJIRGzguLlo0BGOAMy0PCCmMovzgU/5xZJgVrqQ=";
 
   meta = {
     description = "Front-end framework for faster and easier web development";
