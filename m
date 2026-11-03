From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripgrep-all: fix forced system libraries
Date: Tue, 03 Nov 2026 22:02:35 +0000
Message-ID: <582843.patch.cf9ff45542c1@nixpkgs.nixlore.dev>
In-Reply-To: <582843@nixpkgs.nixlore.dev>
References: <582843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582843/commits/cf9ff45542c18122d528c99f0f505137719d9ff9
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripgrep-all/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ri/ripgrep-all/package.nix b/pkgs/by-name/ri/ripgrep-all/package.nix
index 75b7d7968344..6e38521fb3e7 100644
--- a/pkgs/by-name/ri/ripgrep-all/package.nix
+++ b/pkgs/by-name/ri/ripgrep-all/package.nix
@@ -9,6 +9,11 @@
   ripgrep,
   zip,
   fzf,
+  pkg-config,
+  bzip2,
+  zstd,
+  xz,
+  sqlite,
 }:
 
 let
@@ -40,6 +45,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     poppler-utils
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+    xz
+    bzip2
+    sqlite
   ];
 
   nativeCheckInputs = path;
