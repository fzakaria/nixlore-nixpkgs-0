From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enumer: wrap GO path, and reduce bin size
Date: Fri, 16 Oct 2026 01:47:13 +0000
Message-ID: <574673.patch.804d3117191b@nixpkgs.nixlore.dev>
In-Reply-To: <574673@nixpkgs.nixlore.dev>
References: <574673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574673/commits/804d3117191bb301567cfb30ded15804edce95b4
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `lgflags` to reduce bin size
Added `makeWrapper` to wrap GO path
---
 pkgs/by-name/en/enumer/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/en/enumer/package.nix b/pkgs/by-name/en/enumer/package.nix
index df70121aba9c..75003dc35ed7 100644
--- a/pkgs/by-name/en/enumer/package.nix
+++ b/pkgs/by-name/en/enumer/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  makeWrapper,
+  go,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,6 +19,21 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-JixRpxMSi7pEFrR4NyrRIP84qFr9IAHdGmQblAjUUWs=";
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  ldflags = [
+    "-s"
+  ];
+
+  allowGoReference = true;
+
+  postFixup = ''
+    wrapProgram "$out/bin/enumer" \
+      --prefix PATH : ${go}/bin
+  '';
+
   meta = {
     description = "Go tool to auto generate methods for enums";
     homepage = "https://github.com/dmarkham/enumer";
