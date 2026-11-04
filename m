From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] golazo: Fix libnotify dependency
Date: Wed, 04 Nov 2026 01:09:46 +0000
Message-ID: <582941.patch.132942e1a938@nixpkgs.nixlore.dev>
In-Reply-To: <582941@nixpkgs.nixlore.dev>
References: <582941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582941/commits/132942e1a9384f7407aaf0ca408b87f92d72ae3d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4942acfc1929a800714a84a61e5a9b98258fc96b)
---
 pkgs/by-name/go/golazo/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
index eb377e1ec97e..074318f75e58 100644
--- a/pkgs/by-name/go/golazo/package.nix
+++ b/pkgs/by-name/go/golazo/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   gitUpdater,
   libnotify,
+  makeWrapper,
 }:
 buildGoModule (finalAttrs: {
   pname = "golazo";
@@ -21,12 +22,21 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libnotify ];
-
   ldflags = [
     "-X github.com/0xjuanma/golazo/cmd.Version=v${finalAttrs.version}"
   ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/golazo \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          libnotify
+        ]
+      }
+  '';
+
   __structuredAttrs = true;
   strictDeps = true;
 
