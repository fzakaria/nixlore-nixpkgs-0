From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] hdl-dump: add updateScript
Date: Tue, 10 Nov 2026 22:56:13 +0000
Message-ID: <586446.patch.308a23b16490@nixpkgs.nixlore.dev>
In-Reply-To: <586446@nixpkgs.nixlore.dev>
References: <586446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586446/commits/308a23b1649007ff61ba862c65d8c83727d7b396
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is <version>-unstable-<date> and src is pinned by rev, so the generic rewriter finds only the release version, which is not newer than the unstable version, and the bot skips the package. nix-update with --version=branch moves to the newest commit. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/by-name/hd/hdl-dump/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hd/hdl-dump/package.nix b/pkgs/by-name/hd/hdl-dump/package.nix
index e8444696f962..017c4950c4e2 100644
--- a/pkgs/by-name/hd/hdl-dump/package.nix
+++ b/pkgs/by-name/hd/hdl-dump/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
@@ -26,6 +27,10 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     homepage = "https://github.com/ps2homebrew/hdl-dump";
     description = "PlayStation 2 HDLoader image dump/install utility";
