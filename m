From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbforth: Add writableTmpDirAsHomeHook for installCheck phase
Date: Thu, 09 Oct 2025 15:41:26 +0000
Message-ID: <450343.patch.9dbf04243b33@nixpkgs.nixlore.dev>
In-Reply-To: <450343@nixpkgs.nixlore.dev>
References: <450343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450343/commits/9dbf04243b335b877c82506981ce0ccaad25aa30
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest `gforth` versions require a writable home directory during
runtime for cache purposes. Thus, for the installCheckPhase to work,
this commit adds the writableTmpDirAsHomeHook to the
nativeInstallCheckInputs.
---
 pkgs/by-name/gb/gbforth/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gb/gbforth/package.nix b/pkgs/by-name/gb/gbforth/package.nix
index 924068150f2d..4ad496b1cbc2 100644
--- a/pkgs/by-name/gb/gbforth/package.nix
+++ b/pkgs/by-name/gb/gbforth/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   gforth,
+  writableTmpDirAsHomeHook,
   unstableGitUpdater,
 }:
 
@@ -35,6 +36,11 @@ stdenv.mkDerivation {
   '';
 
   doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
   installCheckPhase = ''
     runHook preInstallCheck
     $out/bin/gbforth examples/simon/simon.fs
