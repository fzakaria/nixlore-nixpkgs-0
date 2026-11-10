From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] heatseeker: add updateScript
Date: Tue, 10 Nov 2026 14:26:55 +0000
Message-ID: <586146.patch.1a2582ff4936@nixpkgs.nixlore.dev>
In-Reply-To: <586146@nixpkgs.nixlore.dev>
References: <586146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586146/commits/1a2582ff49365b745086e6004161e643ac82d0e5
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/he/heatseeker/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/he/heatseeker/package.nix b/pkgs/by-name/he/heatseeker/package.nix
index 688cccf55ad1..02f96084c509 100644
--- a/pkgs/by-name/he/heatseeker/package.nix
+++ b/pkgs/by-name/he/heatseeker/package.nix
@@ -5,6 +5,7 @@
   coreutils,
   libgit2,
   pkg-config,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,6 +38,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "screen::unix::tests::winsize_test"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "General-purpose fuzzy selector";
     homepage = "https://github.com/rschmitt/heatseeker";
