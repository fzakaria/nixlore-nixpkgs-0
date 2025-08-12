From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vors: 3.1.0 -> 5.0.0
Date: Tue, 12 Aug 2025 18:41:35 +0000
Message-ID: <433161.patch.a80d56eea294@nixpkgs.nixlore.dev>
In-Reply-To: <433161@nixpkgs.nixlore.dev>
References: <433161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433161/commits/a80d56eea2945d891f752e9d187b9975a1ac0c47
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updateScript was not working due to a URL change, so that is fixed in
this commit.

I also took the opportunity to move to buildGoModule.
---
 pkgs/by-name/vo/vors/package.nix | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
index b8c6dc90f9e5..4852cde0a6fa 100644
--- a/pkgs/by-name/vo/vors/package.nix
+++ b/pkgs/by-name/vo/vors/package.nix
@@ -11,21 +11,24 @@
   pkg-config,
   opusfile,
   sox,
+  libogg,
   makeWrapper,
+  buildGoModule,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "vors";
-  version = "3.1.0";
+  version = "5.0.0";
 
   src = fetchurl {
     url = "http://www.vors.stargrave.org/download/vors-${finalAttrs.version}.tar.zst";
-    hash = "sha256-ZRQI96j0n00eh1qxO8NgJeOQPU9bfzHoHa45xQNuzv8=";
+    hash = "sha256-DpwnhfexF/yw2emn1xrhKbGNbk9Z6wm5A2azQSAdmpA=";
   };
 
+  vendorHash = null;
   buildInputs = [
-    go
     opusfile
+    libogg
     sox
   ];
 
@@ -36,21 +39,26 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  subPackages = [
+    "cmd/vad"
+    "cmd/keygen"
+    "cmd/server"
+    "cmd/client"
+  ];
+
   preConfigure = "export GOCACHE=$NIX_BUILD_TOP/gocache";
 
-  buildPhase = ''
-    runHook preBuild
+  preBuild = ''
     ./mk-non-static
     mkdir -p ./local/lib # Required to prevent building libopusfile
-    ./build
-    runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    mkdir -p "$out"/bin
-    cp -f bin/* "$out"/bin
-    chmod 755 "$out"/bin/*
+    install -Dm755 "$GOPATH"/bin/client "$out"/bin/vors-client
+    install -Dm755 "$GOPATH"/bin/keygen "$out"/bin/vors-keygen
+    install -Dm755 "$GOPATH"/bin/server "$out"/bin/vors-server
+    install -Dm755 "$GOPATH"/bin/vad "$out"/bin/vors-vad
     runHook postInstall
   '';
 
@@ -70,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Very simple and usable multi-user VoIP solution";
-    downloadPage = "http://www.vors.stargrave.org/Install.html";
+    downloadPage = "http://www.vors.stargrave.org/INSTALL.html";
     homepage = "http://www.vors.stargrave.org/";
     license = lib.licenses.gpl3Only;
     longDescription = ''
