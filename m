From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oidcwarden: fix build with system sqlite and zstd
Date: Tue, 10 Nov 2026 23:56:03 +0000
Message-ID: <586485.patch.3254303f3c69@nixpkgs.nixlore.dev>
In-Reply-To: <586485@nixpkgs.nixlore.dev>
References: <586485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586485/commits/3254303f3c69b8707bf2e34e176963f3d1a9d8fa
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oidcwarden/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/oi/oidcwarden/package.nix b/pkgs/by-name/oi/oidcwarden/package.nix
index f621dc918500..294688b35468 100644
--- a/pkgs/by-name/oi/oidcwarden/package.nix
+++ b/pkgs/by-name/oi/oidcwarden/package.nix
@@ -9,6 +9,8 @@
   dbBackend ? "sqlite",
   libmysqlclient,
   libpq,
+  sqlite,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -29,6 +31,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    sqlite
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]
   ++ lib.optional (dbBackend == "mysql") libmysqlclient
