From: "ethanbodzioney" <etbodz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sketchybar: fix darwin build
Date: Mon, 13 Jul 2026 19:22:23 +0000
Message-ID: <541571.patch.174bd66b7677@nixpkgs.nixlore.dev>
In-Reply-To: <541571@nixpkgs.nixlore.dev>
References: <541571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541571/commits/174bd66b7677fa2dae76e6c3c4047125f5f35bb5
X-GitHub-Login: bodzioney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/sketchybar/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sk/sketchybar/package.nix b/pkgs/by-name/sk/sketchybar/package.nix
index 68106fd82420..4d615ad3b9a8 100644
--- a/pkgs/by-name/sk/sketchybar/package.nix
+++ b/pkgs/by-name/sk/sketchybar/package.nix
@@ -5,6 +5,7 @@
   nix-update-script,
   apple-sdk_15,
   versionCheckHook,
+  llvmPackages,
 }:
 
 let
@@ -28,12 +29,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5tyc/yYzdV/3JTtujuj7le/14XkC7TlN/nZg7tOZsNg=";
   };
 
+  nativeBuildInputs = [
+    # TODO: Remove once #536365 reaches this branch
+    llvmPackages.lld
+  ];
+
   buildInputs = [
     apple-sdk_15
   ];
 
   makeFlags = [ target ];
 
+  # TODO: Remove once #536365 reaches this branch
+  env.NIX_CFLAGS_LINK = "-fuse-ld=lld";
+
   installPhase = ''
     runHook preInstall
 
