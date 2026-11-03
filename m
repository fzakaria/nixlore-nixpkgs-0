From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sqlpage: add updateScript
Date: Tue, 03 Nov 2026 22:20:35 +0000
Message-ID: <582850.patch.44408e1ca176@nixpkgs.nixlore.dev>
In-Reply-To: <582850@nixpkgs.nixlore.dev>
References: <582850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582850/commits/44408e1ca1764472fea92d97169757f1d0430386
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude-Code
---
 pkgs/by-name/sq/sqlpage/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sq/sqlpage/package.nix b/pkgs/by-name/sq/sqlpage/package.nix
index e8a52389a287..4a2cf5a494e5 100644
--- a/pkgs/by-name/sq/sqlpage/package.nix
+++ b/pkgs/by-name/sq/sqlpage/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   fetchNpmDeps,
   lib,
+  nix-update-script,
   nodejs,
   npmHooks,
   pkg-config,
@@ -47,6 +48,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "SQL-only webapp builder, empowering data analysts to build websites and applications quickly";
     downloadPage = "https://github.com/sqlpage/SQLpage";
