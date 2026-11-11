From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tenere: fix build with system libraries
Date: Wed, 11 Nov 2026 20:48:32 +0000
Message-ID: <586901.patch.8e243454a01e@nixpkgs.nixlore.dev>
In-Reply-To: <586901@nixpkgs.nixlore.dev>
References: <586901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586901/commits/8e243454a01e1b42abdbec6cfb037b629148f432
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenere/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
index 6fd0be23e28f..1dde38fa2b0a 100644
--- a/pkgs/by-name/te/tenere/package.nix
+++ b/pkgs/by-name/te/tenere/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  oniguruma,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tenere";
@@ -17,6 +19,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   requiredSystemFeatures = [ "big-parallel" ]; # for fat LTO from upstream
 
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    oniguruma
+  ];
+
+  # Let libgit2-sys use its bundled libgit2 because nixpkgs' libgit2 is newer
+  # than the version this package supports. Revisit after updating the package.
+  preBuild = ''
+    unset LIBGIT2_NO_VENDOR
+  '';
+
   meta = {
     description = "Terminal interface for large language models (LLMs)";
     homepage = "https://github.com/pythops/tenere";
