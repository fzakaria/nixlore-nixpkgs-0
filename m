From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] somo: 1.1.0 -> 1.2.0
Date: Tue, 02 Sep 2025 15:02:43 +0000
Message-ID: <439590.patch.d535ec48b8c3@nixpkgs.nixlore.dev>
In-Reply-To: <439590@nixpkgs.nixlore.dev>
References: <439590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439590/commits/d535ec48b8c35082fe861589f1e4c6ef67bdeaa9
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/theopfr/somo/blob/v1.2.0/CHANGELOG.md?plain=1#L3-L10
Diff: https://github.com/theopfr/somo/compare/v1.1.0...v1.2.0
---
 pkgs/by-name/so/somo/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/somo/package.nix b/pkgs/by-name/so/somo/package.nix
index 5cee1579ced7..d4cc7c9c9903 100644
--- a/pkgs/by-name/so/somo/package.nix
+++ b/pkgs/by-name/so/somo/package.nix
@@ -5,21 +5,23 @@
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
+  libredirect,
+  iana-etc,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "somo";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "theopfr";
     repo = "somo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HUTaBSy3FemAQH1aKZYTJnUWiq0bU/H6c5Gz3yamPiA=";
+    hash = "sha256-QTW+hsoj8Wrv3BbFCB2aibR27Wu1MA/1gWzAXtPKWsM=";
   };
 
-  cargoHash = "sha256-e3NrEfbWz6h9q4TJnn8jnRmMJbeaEc4Yo3hFlaRLzzQ=";
+  cargoHash = "sha256-xlAdEo11UV1Y49D1LjxH5Oykf/RUoe1w6ZcQpGhfqkk=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -29,6 +31,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
+  nativeCheckInputs = [
+    libredirect.hook
+  ];
+
+  preCheck = ''
+    export NIX_REDIRECTS=/etc/services=${iana-etc}/etc/services
+  '';
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd somo \
       --bash <("$out/bin/somo" generate-completions bash) \
