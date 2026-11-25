From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpExtensions.pdo_sqlsrv: 5.13.3 -> 5.14.0
Date: Wed, 25 Nov 2026 11:14:43 +0000
Message-ID: <592991.patch.d7831095aca1@nixpkgs.nixlore.dev>
In-Reply-To: <592991@nixpkgs.nixlore.dev>
References: <592991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592991/commits/d7831095aca1f98e734a617551b3114f93a743d7
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/pdo_sqlsrv/default.nix       | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/php-packages/pdo_sqlsrv/default.nix b/pkgs/development/php-packages/pdo_sqlsrv/default.nix
index 865376eba6bc..8ac0df1f584c 100644
--- a/pkgs/development/php-packages/pdo_sqlsrv/default.nix
+++ b/pkgs/development/php-packages/pdo_sqlsrv/default.nix
@@ -1,16 +1,29 @@
 {
   stdenv,
   buildPecl,
+  fetchFromGitHub,
   lib,
   libiconv,
   unixodbc,
   php,
 }:
-buildPecl {
+buildPecl (finalAttrs: {
   pname = "pdo_sqlsrv";
+  version = "5.14.0";
 
-  version = "5.13.3";
-  sha256 = "sha256-GYp7N9oGWNNqk9FYoOwXmxN7Ok0kHJCmZQrp7o+R7Eo=";
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "msphpsql";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aB6G+k8A9wsXTW5yo9ofhuIEvz2xDeZk6Qr6lp8J43U=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/source/pdo_sqlsrv";
+
+  # Upstream's source/packagize.sh copies the shared sources into each extension
+  postUnpack = ''
+    cp -r --no-preserve=mode ${finalAttrs.src.name}/source/shared "$sourceRoot"/shared
+  '';
 
   internalDeps = [ php.extensions.pdo ];
 
@@ -18,9 +31,10 @@ buildPecl {
 
   meta = {
     description = "Microsoft Drivers for PHP for SQL Server";
+    changelog = "https://github.com/microsoft/msphpsql/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    homepage = "https://github.com/Microsoft/msphpsql";
+    homepage = "https://github.com/microsoft/msphpsql";
     teams = [ lib.teams.php ];
-    broken = lib.versionAtLeast php.version "8.6";
+    broken = lib.versionOlder php.version "8.4";
   };
-}
+})
