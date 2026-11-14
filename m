From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabularis: fix darwin build
Date: Sat, 14 Nov 2026 22:38:12 +0000
Message-ID: <588381.patch.e09db4c9e2b0@nixpkgs.nixlore.dev>
In-Reply-To: <588381@nixpkgs.nixlore.dev>
References: <588381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588381/commits/e09db4c9e2b0c834995913c8d7fe6b6c10df3cd4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ta/tabularis/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
index 5ee66eb2dd50..1626d9c0582d 100644
--- a/pkgs/by-name/ta/tabularis/package.nix
+++ b/pkgs/by-name/ta/tabularis/package.nix
@@ -13,6 +13,7 @@
   pkg-config,
   openssl,
   sqlite,
+  zstd,
   cacert,
   nix-update-script,
 }:
@@ -62,6 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     sqlite
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     webkitgtk_4_1
