From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-prefetch-scripts: use bash without readline
Date: Sat, 13 Dec 2025 00:09:16 +0000
Message-ID: <470300.patch.af254e78b431@nixpkgs.nixlore.dev>
In-Reply-To: <470300@nixpkgs.nixlore.dev>
References: <470300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470300/commits/af254e78b431995fdfb08441b7c632f9f37885ea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need that here and it reduces closure size.
---
 .../tools/package-management/nix-prefetch-scripts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 579814a3bacf..4b78327c7091 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   makeWrapper,
   buildEnv,
-  bash,
+  bashNonInteractive,
   breezy,
   cacert,
   coreutils,
@@ -28,7 +28,7 @@ let
 
       strictDeps = true;
       nativeBuildInputs = [ makeWrapper ];
-      buildInputs = [ bash ];
+      buildInputs = [ bashNonInteractive ];
 
       dontUnpack = true;
 
