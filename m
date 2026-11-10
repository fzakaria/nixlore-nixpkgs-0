From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] latexml-oxide: fix build with system sqlite
Date: Tue, 10 Nov 2026 16:45:47 +0000
Message-ID: <586243.patch.e4cb85b40600@nixpkgs.nixlore.dev>
In-Reply-To: <586243@nixpkgs.nixlore.dev>
References: <586243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586243/commits/e4cb85b40600807de997f07d18bbae97697b13ba
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/latexml-oxide/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
index afd3c599062c..a9f10f4725c8 100644
--- a/pkgs/by-name/la/latexml-oxide/package.nix
+++ b/pkgs/by-name/la/latexml-oxide/package.nix
@@ -6,6 +6,7 @@
   libxslt,
   pkg-config,
   rustPlatform,
+  sqlite,
   stdenv,
   texliveBasic,
 }:
@@ -37,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libxml2
     libxslt
+    sqlite
   ];
 
   # use kpsewhich in PATH instead of linking to libkpathsea, which Nixpkgs does not provide
