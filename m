From: "anntnzrb" <anntnzrb@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just: 1.43.1 -> 1.44.1
Date: Tue, 09 Dec 2025 20:31:27 +0000
Message-ID: <469392.patch.7bb655e55aa8@nixpkgs.nixlore.dev>
In-Reply-To: <469392@nixpkgs.nixlore.dev>
References: <469392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469392/commits/7bb655e55aa8ecdfa997d6dd80c71c4e962394a9
X-GitHub-Login: anntnzrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes the mdbook documentation build output path which changed
in recent versions of the upstream project.

https://github.com/casey/just/releases/tag/1.44.1
---
 pkgs/by-name/ju/just/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
index 16655bfe8757..206db6add656 100644
--- a/pkgs/by-name/ju/just/package.nix
+++ b/pkgs/by-name/ju/just/package.nix
@@ -17,7 +17,7 @@
   withDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 }:
 let
-  version = "1.43.1";
+  version = "1.44.1";
 in
 rustPlatform.buildRustPackage {
   inherit version;
@@ -34,10 +34,10 @@ rustPlatform.buildRustPackage {
     owner = "casey";
     repo = "just";
     tag = version;
-    hash = "sha256-ma1P8mcSnU/G/B/pN2tDEVokP+fGShGFodS2TG4wyQY=";
+    hash = "sha256-bjsk2Qsh15VW3KYcBDnOfklkqEHmEioTZ3+40DkVz0M=";
   };
 
-  cargoHash = "sha256-nT5GTAvj2+ytbOpRNNVardchK1aXPCiJGSUp5ZoBCVA=";
+  cargoHash = "sha256-7U81uZhVK/+g7sFgdrHkagX6KL8p+sOpRDf22gqQ0xw=";
 
   nativeBuildInputs =
     lib.optionals (installShellCompletions || installManPages) [ installShellFiles ]
@@ -91,8 +91,8 @@ rustPlatform.buildRustPackage {
       # No linkcheck in sandbox
       echo 'optional = true' >> book/en/book.toml
       mdbook build book/en
-      mkdir -p $doc/share/doc/$name
-      mv ./book/en/build/html $doc/share/doc/$name
+      mkdir -p $doc/share/doc/$name/html
+      mv ./book/en/build/* $doc/share/doc/$name/html/
     ''
     + lib.optionalString installManPages ''
       $out/bin/just --man > ./just.1
