From: "Carl Sverre" <82591+carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] snouty: 0.9.1 -> 0.10.0
Date: Mon, 23 Nov 2026 21:24:56 +0000
Message-ID: <592270.patch.152a31e1576d@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/152a31e1576d46514b7d736598ee5cdba3e3b473
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/antithesishq/snouty/releases/tag/v0.10.0

snouty 0.10.0 depends on aws-lc-sys. cargoSetupHook sets
AWS_LC_SYS_USE_SYSTEM, so the build needs the system aws-lc. Add aws-lc
to buildInputs.

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/sn/snouty/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
index 83a886108f9d..09d7fdc8264b 100644
--- a/pkgs/by-name/sn/snouty/package.nix
+++ b/pkgs/by-name/sn/snouty/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   pkg-config,
+  aws-lc,
   sqlite,
   writableTmpDirAsHomeHook,
   cacert,
@@ -17,16 +18,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snouty";
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "antithesishq";
     repo = "snouty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wm0AtZr63kiuyQ7QfNFaGiSx48jbn2XkbDeE7VyvcOY=";
+    hash = "sha256-bW2B2LRan2amJxrNKjg6AGaNExSqaqmZWsFBu8g62yQ=";
   };
 
-  cargoHash = "sha256-hYnPz3aMS9iEWepJ3LEW0fr274LRgsWw2cnqCjsjDrQ=";
+  cargoHash = "sha256-hfBMPhGK+pUqNXcLCLdIxQE2g1BFaYA6YgRjkGrPiEY=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     sqlite
   ];
 
