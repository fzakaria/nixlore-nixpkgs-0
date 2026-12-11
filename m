From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] nnn: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:14:38 +0000
Message-ID: <600694.patch.09273c38a338@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694/commits/09273c38a338ed4d8968816335bc4e6664478e55
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nnn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/nn/nnn/package.nix b/pkgs/by-name/nn/nnn/package.nix
index a306467167ed..7c3fd72ba363 100644
--- a/pkgs/by-name/nn/nnn/package.nix
+++ b/pkgs/by-name/nn/nnn/package.nix
@@ -5,6 +5,7 @@
   installShellFiles,
   makeWrapper,
   pkg-config,
+  bashNonInteractive,
   file,
   ncurses,
   readline,
@@ -47,12 +48,16 @@ stdenv.mkDerivation (finalAttrs: {
   configFile = lib.optionalString (conf != null) (builtins.toFile "nnn.h" conf);
   preBuild = lib.optionalString (conf != null) "cp ${finalAttrs.configFile} src/nnn.h";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
     pkg-config
   ];
   buildInputs = [
+    bashNonInteractive # Shebangs of the plugins
     readline
     ncurses
   ]
