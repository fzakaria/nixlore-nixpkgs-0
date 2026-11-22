From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gcs: install app bundle on darwin
Date: Sun, 22 Nov 2026 21:56:00 +0000
Message-ID: <591872.patch.fab665d8c7d2@nixpkgs.nixlore.dev>
In-Reply-To: <591872@nixpkgs.nixlore.dev>
References: <591872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591872/commits/fab665d8c7d282cd58931c37bb52c6db216a69bc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gc/gcs/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index 39ab1c951dc6..21e36733eee1 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -6,6 +6,7 @@
   nix-update-script,
   libGL,
   libx11,
+  makeWrapper,
   versionCheckHook,
 }:
 
@@ -30,6 +31,8 @@ buildGoModule (finalAttrs: {
     "-X github.com/richardwilkes/toolbox/v2/xos.AppVersion=${finalAttrs.version}"
   ];
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ makeWrapper ];
+
   __darwinAllowLocalNetworking = true;
 
   checkFlags =
@@ -59,6 +62,15 @@ buildGoModule (finalAttrs: {
     runHook postInstall
   '';
 
+  # upstream's packager (cmd/pack) builds GCS.app from ./gcs and packaging.yml
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mv $out/bin/gcs gcs
+    $GOPATH/bin/pack --release ${finalAttrs.version}
+    mkdir -p $out/Applications
+    mv GCS.app $out/Applications/
+    makeWrapper $out/Applications/GCS.app/Contents/MacOS/gcs $out/bin/gcs
+  '';
+
   # Loaded at runtime
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf $out/bin/gcs \
