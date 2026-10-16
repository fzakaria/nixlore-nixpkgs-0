From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] anki-sync-server: add missing system libs
Date: Fri, 16 Oct 2026 18:42:44 +0000
Message-ID: <574934.patch.016fa43588f6@nixpkgs.nixlore.dev>
In-Reply-To: <574934@nixpkgs.nixlore.dev>
References: <574934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574934/commits/016fa43588f6d87f2cae67987acc79a449086c94
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki-sync-server/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/an/anki-sync-server/package.nix b/pkgs/by-name/an/anki-sync-server/package.nix
index 994e798115ce..4e8e8bf23792 100644
--- a/pkgs/by-name/an/anki-sync-server/package.nix
+++ b/pkgs/by-name/an/anki-sync-server/package.nix
@@ -4,6 +4,8 @@
   anki,
 
   openssl,
+  sqlite,
+  zstd,
   pkg-config,
   buildPackages,
 }:
@@ -35,6 +37,8 @@ rustPlatform.buildRustPackage {
 
   buildInputs = [
     openssl
+    sqlite
+    zstd
   ];
 
   env.PROTOC = lib.getExe buildPackages.protobuf;
