From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fresh-editor: remove `env.RUSTY_V8_ARCHIVE`
Date: Thu, 22 Jan 2026 21:10:53 +0000
Message-ID: <482804.patch.fa2feb99f0fc@nixpkgs.nixlore.dev>
In-Reply-To: <482804@nixpkgs.nixlore.dev>
References: <482804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482804/commits/fa2feb99f0fcab152ba0b571ffdb8e89917aca5a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/sinelaw/fresh/pull/822#issuecomment-3786618059
---
 pkgs/by-name/fr/fresh-editor/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index 2da138e64ed7..9a0acda3191a 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -6,7 +6,6 @@
   openssl,
   gzip,
   gitMinimal,
-  deno,
   nix-update-script,
   versionCheckHook,
 }:
@@ -37,10 +36,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
-  # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
-  # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
-  env.RUSTY_V8_ARCHIVE = deno.librusty_v8;
-
   preBuild = ''
     mkdir -p $out/share/fresh-editor/plugins/
   '';
