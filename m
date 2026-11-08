From: "Neil Green" <neil@bothy.technology>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlx-cli: use system sqlite instead of bundled sqlite
Date: Sun, 08 Nov 2026 20:42:12 +0000
Message-ID: <585098.patch.673add4a140d@nixpkgs.nixlore.dev>
In-Reply-To: <585098@nixpkgs.nixlore.dev>
References: <585098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585098/commits/673add4a140d96376efb05cb22b1dc14376f2ed7
X-GitHub-Login: neilg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlx-cli/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sq/sqlx-cli/package.nix b/pkgs/by-name/sq/sqlx-cli/package.nix
index d5e08028a73b..f33754e4213e 100644
--- a/pkgs/by-name/sq/sqlx-cli/package.nix
+++ b/pkgs/by-name/sq/sqlx-cli/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   pkg-config,
   openssl,
+  sqlite,
   libiconv,
   testers,
   sqlx-cli,
@@ -40,13 +41,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libiconv
-    ];
+  buildInputs = [
+    sqlite
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
 
   postInstall = ''
     for shell in bash fish zsh; do
