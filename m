From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] syncstorage-rs: use system aws-lc
Date: Wed, 18 Nov 2026 00:11:11 +0000
Message-ID: <589699.patch.8e711f0383a6@nixpkgs.nixlore.dev>
In-Reply-To: <589699@nixpkgs.nixlore.dev>
References: <589699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589699/commits/8e711f0383a63ad6dd250f5e1e4b06e6c4abb3ce
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncstorage-rs/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
index da1490b31b1a..03ca3f6ee775 100644
--- a/pkgs/by-name/sy/syncstorage-rs/package.nix
+++ b/pkgs/by-name/sy/syncstorage-rs/package.nix
@@ -8,6 +8,7 @@
   libmysqlclient,
   libpq,
   openssl,
+  aws-lc,
   makeBinaryWrapper,
   lib,
   nix-update-script,
@@ -51,12 +52,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     python3
   ];
 
-  buildInputs =
-    lib.optional (dbBackend == "mysql") libmysqlclient
-    ++ lib.optionals (dbBackend == "postgresql") [
-      libpq
-      openssl
-    ];
+  buildInputs = [
+    aws-lc
+  ]
+  ++ lib.optional (dbBackend == "mysql") libmysqlclient
+  ++ lib.optionals (dbBackend == "postgresql") [
+    libpq
+    openssl
+  ];
 
   buildNoDefaultFeatures = true;
   # The syncserver "postgres" feature only enables syncstorage-db/postgres.
