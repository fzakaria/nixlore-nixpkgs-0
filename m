From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_search: fix forced system libraries
Date: Sun, 25 Oct 2026 18:01:22 +0000
Message-ID: <578922.patch.5fc1d604b193@nixpkgs.nixlore.dev>
In-Reply-To: <578922@nixpkgs.nixlore.dev>
References: <578922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578922/commits/5fc1d604b1936ff8f2a95be0cee35b744ff4c035
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_search.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
index 7b7a24fcac1d..a769fdebcff3 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_search.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_search.nix
@@ -6,6 +6,8 @@
   lib,
   nix-update-script,
   openblas,
+  zstd,
+  aws-lc,
   pkg-config,
   postgresql,
   stdenv,
@@ -87,7 +89,11 @@ buildPgrxExtension (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openblas ];
+  buildInputs = [
+    zstd
+    aws-lc
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ openblas ];
 
   # pgrx tests try to install the extension into postgresql nix store
   doCheck = false;
