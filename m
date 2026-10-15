From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlpage: add updateScript
Date: Thu, 15 Oct 2026 20:44:42 +0000
Message-ID: <574594.patch.b56a333397f6@nixpkgs.nixlore.dev>
In-Reply-To: <574594@nixpkgs.nixlore.dev>
References: <574594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574594/commits/b56a333397f651a0d395d2a47dd68673dcb7279a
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
