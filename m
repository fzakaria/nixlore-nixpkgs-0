From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcp: add missing dependencies
Date: Thu, 12 Nov 2026 01:34:48 +0000
Message-ID: <586989.patch.c7437acc0ef6@nixpkgs.nixlore.dev>
In-Reply-To: <586989@nixpkgs.nixlore.dev>
References: <586989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586989/commits/c7437acc0ef61827434fe183b7c1311504ac5b81
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rcp/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
index ca936f1f27e9..141921805f05 100644
--- a/pkgs/by-name/rc/rcp/package.nix
+++ b/pkgs/by-name/rc/rcp/package.nix
@@ -2,6 +2,8 @@
   lib,
   pkgsStatic,
   fetchFromGitHub,
+  aws-lc,
+  pkg-config,
 }:
 
 pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
@@ -30,6 +32,14 @@ pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
   # state are only supported under nextest's process isolation or single-threaded libtest
   dontUseCargoParallelTests = true;
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
   meta = {
     changelog = "https://github.com/wykurz/rcp/releases/tag/v${finalAttrs.version}";
     description = "Tools to efficiently copy, remove and link large filesets";
