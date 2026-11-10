From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] tacent: add updateScript
Date: Tue, 10 Nov 2026 22:56:05 +0000
Message-ID: <586446.patch.c4b1d4fbd048@nixpkgs.nixlore.dev>
In-Reply-To: <586446@nixpkgs.nixlore.dev>
References: <586446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586446/commits/c4b1d4fbd048513033b668e016a65600e1538ef9
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is <version>-unstable-<date> and src is pinned by rev, so the generic rewriter only changes the version and the source hash stays equal (bot reason hashes-equal). nix-update with --version=branch moves to the newest commit. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/by-name/ta/tacent/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
index 00604d762118..8530dc597b5b 100644
--- a/pkgs/by-name/ta/tacent/package.nix
+++ b/pkgs/by-name/ta/tacent/package.nix
@@ -1,6 +1,7 @@
 {
   cmake,
   fetchFromGitHub,
+  nix-update-script,
   lib,
   ninja,
   libx11,
@@ -26,6 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "C++ library providing linear algebra and various utility functions";
     longDescription = ''
