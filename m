From: =?utf-8?q?Ramona_=C5=81uczkiewicz?= <ramona@luczkiewi.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlx-cli: add the missing sqlite dependency
Date: Mon, 09 Nov 2026 07:57:55 +0000
Message-ID: <585305.patch.ba98d46ba2c5@nixpkgs.nixlore.dev>
In-Reply-To: <585305@nixpkgs.nixlore.dev>
References: <585305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585305/commits/ba98d46ba2c5a35b4b0ee9fc95ad71890677d50a
X-GitHub-Login: ramonacat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlx-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sq/sqlx-cli/package.nix b/pkgs/by-name/sq/sqlx-cli/package.nix
index d5e08028a73b..8936b7484b71 100644
--- a/pkgs/by-name/sq/sqlx-cli/package.nix
+++ b/pkgs/by-name/sq/sqlx-cli/package.nix
@@ -10,6 +10,7 @@
   testers,
   sqlx-cli,
   nix-update-script,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -46,6 +47,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       libiconv
+    ]
+    ++ [
+      sqlite
     ];
 
   postInstall = ''
