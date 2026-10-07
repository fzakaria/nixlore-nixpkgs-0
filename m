From: "Jose Garcia" <501jag3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallust: use libgit2 over vendored version
Date: Wed, 07 Oct 2026 00:04:12 +0000
Message-ID: <571110.patch.a3d4ba3125a6@nixpkgs.nixlore.dev>
In-Reply-To: <571110@nixpkgs.nixlore.dev>
References: <571110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571110/commits/a3d4ba3125a6ff826e9b08aed56d653541be5b5d
X-GitHub-Login: Joseg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallust/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wa/wallust/package.nix b/pkgs/by-name/wa/wallust/package.nix
index 59768f6008f2..24a06961af0a 100644
--- a/pkgs/by-name/wa/wallust/package.nix
+++ b/pkgs/by-name/wa/wallust/package.nix
@@ -6,6 +6,8 @@
   imagemagick,
   makeWrapper,
   installShellFiles,
+  libgit2,
+  pkg-config,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wallust";
@@ -20,11 +22,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-XrIi+8p2OZ7O6MTgqKbgN/9gLUbvB7uN9Yr2X1BYHIU=";
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
+    pkg-config
   ];
 
+  buildInputs = [ libgit2 ];
+
   postInstall = ''
     installManPage man/wallust*
     installShellCompletion --cmd wallust \
