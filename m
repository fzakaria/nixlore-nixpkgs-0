From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] radicle-httpd: fix build
Date: Sat, 07 Nov 2026 15:32:35 +0000
Message-ID: <584537.patch.a5c641698a7c@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537/commits/a5c641698a7ced1c1f0c64f6b00b1e0b3ed66971
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-httpd/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 22126f8d0993..16fe476bace4 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -1,6 +1,9 @@
 {
   asciidoctor,
   fetchFromRadicle,
+  pkg-config,
+  libgit2,
+  zstd,
   git,
   installShellFiles,
   lib,
@@ -40,7 +43,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     asciidoctor
     installShellFiles
     makeWrapper
+    pkg-config
   ];
+
+  buildInputs = [
+    libgit2
+    zstd
+  ];
+
   nativeCheckInputs = [ git ];
 
   doCheck = stdenv.hostPlatform.isLinux;
