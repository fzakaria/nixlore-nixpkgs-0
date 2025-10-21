From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vecstore: init at 0.1.0-unstable-2026-09-01
Date: Tue, 21 Oct 2025 06:46:28 +0000
Message-ID: <454087.c3424967674@nixpkgs.nixlore.dev>
In-Reply-To: <454087@nixpkgs.nixlore.dev>
References: <454087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454087#issuecomment-3424967674
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding nixfmt formatting: I don't currently have Nix installed locally, so I wasn't able to run nixfmt. Would you be able to help with the formatting, or should I install Nix and format it myself in a follow-up commit?

```diff
diff --git i/pkgs/by-name/ve/vecstore/package.nix w/pkgs/by-name/ve/vecstore/package.nix
index bbc1e9f31cc1..7709561eabb2 100644
--- i/pkgs/by-name/ve/vecstore/package.nix
+++ w/pkgs/by-name/ve/vecstore/package.nix
@@ -1,10 +1,11 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, protobuf
-, stdenv
-, darwin
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf,
+  stdenv,
+  darwin,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -33,7 +34,10 @@ rustPlatform.buildRustPackage rec {
   buildFeatures = [ "server" ];
 
   # Build only the server binary
-  cargoBuildFlags = [ "--bin" "vecstore-server" ];
+  cargoBuildFlags = [
+    "--bin"
+    "vecstore-server"
+  ];
 
   meta = with lib; {
     description = "High-performance embeddable vector database (100/100 feature matrix vs competitors) - HNSW, hybrid search, multi-language, production-ready";
```
