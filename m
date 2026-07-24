From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jan: use stdenvNoCC on darwin
Date: Fri, 24 Jul 2026 21:19:13 +0000
Message-ID: <545389.patch.9b97dae064ce@nixpkgs.nixlore.dev>
In-Reply-To: <545389@nixpkgs.nixlore.dev>
References: <545389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545389/commits/9b97dae064ce1e1ff318d3e3db251e3d6455e243
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin build only unpacks a prebuilt bundle and wraps it; nothing
is compiled, so the C toolchain is unnecessary.

Assisted-by: Claude Code
---
 pkgs/by-name/ja/jan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index f0ea40c96961..0eaa1fb73f30 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -5,7 +5,7 @@
   config,
   cudaPackages,
   cudaSupport ? config.cudaSupport,
-  stdenv,
+  stdenvNoCC,
   fetchzip,
   makeWrapper,
 }:
@@ -62,7 +62,7 @@ let
     inherit passthru meta;
   };
 
-  darwin = stdenv.mkDerivation {
+  darwin = stdenvNoCC.mkDerivation {
     inherit pname version;
 
     src = darwin-src;
@@ -89,4 +89,4 @@ let
     inherit passthru meta;
   };
 in
-if stdenv.hostPlatform.isDarwin then darwin else linux
+if stdenvNoCC.hostPlatform.isDarwin then darwin else linux
