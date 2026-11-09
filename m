From: "seeker" <gmx472@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskchampion-sync-server: fix build with system SQLite and zstd
Date: Mon, 09 Nov 2026 07:32:03 +0000
Message-ID: <585293.patch.f97f1ccfff19@nixpkgs.nixlore.dev>
In-Reply-To: <585293@nixpkgs.nixlore.dev>
References: <585293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585293/commits/f97f1ccfff199229a42e5f7ef7feb01eb9495c60
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Cargo setup hook now requires libsqlite3-sys and zstd-sys to use
system libraries. Supply their development inputs and pkg-config so
both build scripts can discover them.

Related to https://github.com/NixOS/nixpkgs/issues/570940
Related to https://github.com/NixOS/nixpkgs/issues/570944

Assisted-by: Codex (GPT-6)
---
 .../by-name/ta/taskchampion-sync-server/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/taskchampion-sync-server/package.nix b/pkgs/by-name/ta/taskchampion-sync-server/package.nix
index 5a1c96a8b69f..bce560e5739e 100644
--- a/pkgs/by-name/ta/taskchampion-sync-server/package.nix
+++ b/pkgs/by-name/ta/taskchampion-sync-server/package.nix
@@ -2,8 +2,11 @@
   fetchFromGitHub,
   lib,
   openssl,
+  pkg-config,
   rustPlatform,
+  sqlite,
   stdenv,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "taskchampion-sync-server";
@@ -24,9 +27,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     OPENSSL_NO_VENDOR = 1;
   };
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    openssl
-  ];
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    sqlite
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
 
   meta = {
     description = "Sync server for Taskwarrior 3";
