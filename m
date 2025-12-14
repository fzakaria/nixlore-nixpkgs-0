From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leanify: setup updateScript
Date: Sun, 14 Dec 2025 10:17:45 +0000
Message-ID: <470683.patch.521ac46b14d1@nixpkgs.nixlore.dev>
In-Reply-To: <470683@nixpkgs.nixlore.dev>
References: <470683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470683/commits/521ac46b14d10612ebbedec428a2ae8a7f1fa9a1
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Always update to the latest unstable commit, as the last release/tag was
in 2015.
---
 pkgs/by-name/le/leanify/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/le/leanify/package.nix b/pkgs/by-name/le/leanify/package.nix
index f1a81c440f42..f136400c0496 100644
--- a/pkgs/by-name/le/leanify/package.nix
+++ b/pkgs/by-name/le/leanify/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libiconv,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
@@ -44,6 +45,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Lightweight lossless file minifier/optimizer";
     longDescription = ''
