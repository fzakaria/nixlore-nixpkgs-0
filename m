From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightningcss: fix darwin build with system jemalloc
Date: Wed, 18 Nov 2026 12:02:52 +0000
Message-ID: <589902.patch.f19d674a6c31@nixpkgs.nixlore.dev>
In-Reply-To: <589902@nixpkgs.nixlore.dev>
References: <589902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589902/commits/f19d674a6c31e25d61e19ff2d116de8a07af4023
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/lightningcss/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/lightningcss/package.nix b/pkgs/by-name/li/lightningcss/package.nix
index a06ae76353c9..f64cca071269 100644
--- a/pkgs/by-name/li/lightningcss/package.nix
+++ b/pkgs/by-name/li/lightningcss/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   rustPlatform,
+  jemalloc,
   fetchFromGitHub,
   nix-update-script,
 }:
@@ -39,6 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--lib"
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # jemalloc-sys 0.3.2 expects unprefixed symbols when JEMALLOC_OVERRIDE is set,
+    # so use jemalloc (unprefixed on darwin) instead of the _rjem_-prefixed rust-jemalloc-sys
+    JEMALLOC_OVERRIDE = "${lib.getLib jemalloc}/lib/libjemalloc${stdenv.hostPlatform.extensions.sharedLibrary}";
+  };
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
