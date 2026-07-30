From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-media-repo: bump `libheif` dependency
Date: Thu, 30 Jul 2026 10:48:46 +0000
Message-ID: <547367.patch.a0eecb768419@nixpkgs.nixlore.dev>
In-Reply-To: <547367@nixpkgs.nixlore.dev>
References: <547367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547367/commits/a0eecb768419db2ab4a305e5e0cfd1a36d2b2625
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/matrix-media-repo/libheif-bump.patch   | 41 +++++++++++++++++++
 pkgs/by-name/ma/matrix-media-repo/package.nix | 18 +++++---
 2 files changed, 53 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ma/matrix-media-repo/libheif-bump.patch

diff --git a/pkgs/by-name/ma/matrix-media-repo/libheif-bump.patch b/pkgs/by-name/ma/matrix-media-repo/libheif-bump.patch
new file mode 100644
index 000000000000..62ab76700248
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-media-repo/libheif-bump.patch
@@ -0,0 +1,41 @@
+From 5b0900ea0767edbbaa7ef46b751f1e703bdb27fa Mon Sep 17 00:00:00 2001
+From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
+Date: Thu, 30 Jul 2026 12:33:17 +0200
+Subject: [PATCH] update libheif to v1.23.1
+
+---
+ go.mod | 2 +-
+ go.sum | 4 ++--
+ 2 files changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/go.mod b/go.mod
+index b228f3e..4175ef7 100644
+--- a/go.mod
++++ b/go.mod
+@@ -54,7 +54,7 @@ require (
+ 	github.com/redis/go-redis/v9 v9.7.0
+ 	github.com/sabhiram/go-gitignore v0.0.0-20210923224102-525f6e181f06
+ 	github.com/stretchr/testify v1.10.0
+-	github.com/strukturag/libheif v1.19.5
++	github.com/strukturag/libheif v1.23.1
+ 	github.com/t2bot/go-leaky-bucket v1.0.0
+ 	github.com/t2bot/go-singleflight-streams v1.0.0
+ 	github.com/t2bot/go-typed-singleflight v0.0.3
+diff --git a/go.sum b/go.sum
+index c15be35..895f091 100644
+--- a/go.sum
++++ b/go.sum
+@@ -368,8 +368,8 @@ github.com/stretchr/testify v1.8.0/go.mod h1:yNjHg4UonilssWZ8iaSj1OCr/vHnekPRkoO
+ github.com/stretchr/testify v1.8.2/go.mod h1:w2LPCIKwWwSfY2zedu0+kehJoqGctiVI29o6fzry7u4=
+ github.com/stretchr/testify v1.10.0 h1:Xv5erBjTwe/5IxqUQTdXv5kgmIvbHo3QQyRwhJsOfJA=
+ github.com/stretchr/testify v1.10.0/go.mod h1:r2ic/lqez/lEtzL7wO/rwa5dbSLXVDPFyf8C91i36aY=
+-github.com/strukturag/libheif v1.19.5 h1:YLf0RO6mNQYeeNkFSk/Uto8EyUOCzDpLPjbEBoeV9Io=
+-github.com/strukturag/libheif v1.19.5/go.mod h1:E/PNRlmVtrtj9j2AvBZlrO4dsBDu6KfwDZn7X1Ce8Ks=
++github.com/strukturag/libheif v1.23.1 h1:bEjYArYIXfTqWzLYBOM+Wax1yCV5oWMCM3hJRq1aQOQ=
++github.com/strukturag/libheif v1.23.1/go.mod h1:E/PNRlmVtrtj9j2AvBZlrO4dsBDu6KfwDZn7X1Ce8Ks=
+ github.com/stvp/tempredis v0.0.0-20181119212430-b82af8480203 h1:QVqDTf3h2WHt08YuiTGPZLls0Wq99X9bWd0Q5ZSBesM=
+ github.com/stvp/tempredis v0.0.0-20181119212430-b82af8480203/go.mod h1:oqN97ltKNihBbwlX8dLpwxCl3+HnXKV/R0e+sRLd9C8=
+ github.com/t2bot/go-leaky-bucket v1.0.0 h1:w16tqQj4pslBFNc8xEYvOcu5rt8QhLugx1e5TKyT9zI=
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/ma/matrix-media-repo/package.nix b/pkgs/by-name/ma/matrix-media-repo/package.nix
index 0a2cc7307807..a286a26e2346 100644
--- a/pkgs/by-name/ma/matrix-media-repo/package.nix
+++ b/pkgs/by-name/ma/matrix-media-repo/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildGoModule,
+  applyPatches,
   fetchFromGitHub,
   pkg-config,
   libde265,
@@ -10,14 +11,19 @@ let
   pname = "matrix-media-repo";
   version = "1.3.8";
 
-  src = fetchFromGitHub {
-    owner = "t2bot";
-    repo = "matrix-media-repo";
-    rev = "v${version}";
-    hash = "sha256-KP1ZyHqeATxk1PCLuM6lPk+GB4Rd0f7ppKVETIURx28=";
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "t2bot";
+      repo = "matrix-media-repo";
+      rev = "v${version}";
+      hash = "sha256-KP1ZyHqeATxk1PCLuM6lPk+GB4Rd0f7ppKVETIURx28=";
+    };
+    patches = [
+      ./libheif-bump.patch
+    ];
   };
 
-  vendorHash = "sha256-+sHy4Lgufs5jdN/V9W06U4dOZrsPiX87zmR1UwGHhQg=";
+  vendorHash = "sha256-AzWZGhqJlHC9MI2jv6Z54C8OqGZIZm8CPqoaLwbtyA8=";
 
   asset-compiler = buildGoModule {
     pname = "${pname}-compile_assets";
