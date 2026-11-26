From: "jel" <git@jel.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lucida-downloader: 0.9.0 -> 0.10.0
Date: Thu, 26 Nov 2026 00:00:17 +0000
Message-ID: <593348.patch.cd58589a867e@nixpkgs.nixlore.dev>
In-Reply-To: <593348@nixpkgs.nixlore.dev>
References: <593348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593348/commits/cd58589a867e02149c87d2a0bea428b160585a9e
X-GitHub-Login: jelni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucida-downloader/package.nix | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lu/lucida-downloader/package.nix b/pkgs/by-name/lu/lucida-downloader/package.nix
index 4f5b4089dde5..51aa4b6401cb 100644
--- a/pkgs/by-name/lu/lucida-downloader/package.nix
+++ b/pkgs/by-name/lu/lucida-downloader/package.nix
@@ -1,6 +1,7 @@
 {
   aws-lc,
   fetchFromGitHub,
+  installShellFiles,
   lib,
   nix-update-script,
   pkg-config,
@@ -9,23 +10,37 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lucida-downloader";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "jelni";
     repo = "lucida-downloader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7mq6xoafXqhqhe9vLdc67aGzlUrD8hTyCGkIyqndfPA=";
+    hash = "sha256-OALy97PDLonwhk9SGSlrjfr1qSSQ6kxgfpWDWgJhl9Q=";
   };
 
   passthru.updateScript = nix-update-script { };
 
-  cargoHash = "sha256-lUxPPykO/U7bVgtw3yGxqD0PbqHng5bIW0krvYW7+Kw=";
+  cargoHash = "sha256-ndm66VMnGeIitDKslsIq8C5H3x6bgV6BuG1DYXHeVv8=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
 
   buildInputs = [ aws-lc ];
 
+  postInstall =
+    let
+      path = "target/*/release/build/lucida-downloader-*/out";
+    in
+    ''
+      installShellCompletion \
+        --bash ${path}/lucida.bash \
+        --fish ${path}/lucida.fish \
+        --zsh ${path}/_lucida
+    '';
+
   meta = {
     description = "Multithreaded client for downloading music for free with lucida";
     homepage = "https://github.com/jelni/lucida-downloader";
