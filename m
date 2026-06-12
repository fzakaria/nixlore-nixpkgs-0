From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] golazo: Fix libnotify dependency
Date: Fri, 12 Jun 2026 04:26:24 +0000
Message-ID: <530925.patch.4942acfc1929@nixpkgs.nixlore.dev>
In-Reply-To: <530925@nixpkgs.nixlore.dev>
References: <530925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530925/commits/4942acfc1929a800714a84a61e5a9b98258fc96b
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golazo/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
index 9988aa0a5290..eaf97c9af493 100644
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
 
