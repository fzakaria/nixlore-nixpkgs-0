From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phpExtensions.sqlsrv: 5.13.3 -> 5.14.0
Date: Wed, 25 Nov 2026 11:14:42 +0000
Message-ID: <592991.patch.fa320ca603f7@nixpkgs.nixlore.dev>
In-Reply-To: <592991@nixpkgs.nixlore.dev>
References: <592991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592991/commits/fa320ca603f7a9dfa2ac6ad823e2c7caf816a26a
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/sqlsrv/default.nix           | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/php-packages/sqlsrv/default.nix b/pkgs/development/php-packages/sqlsrv/default.nix
index 8f31d06628e4..4743842832af 100644
--- a/pkgs/development/php-packages/sqlsrv/default.nix
+++ b/pkgs/development/php-packages/sqlsrv/default.nix
@@ -1,24 +1,38 @@
 {
   stdenv,
   buildPecl,
+  fetchFromGitHub,
   lib,
   php,
   unixodbc,
   libiconv,
 }:
-buildPecl {
+buildPecl (finalAttrs: {
   pname = "sqlsrv";
+  version = "5.14.0";
 
-  version = "5.13.3";
-  sha256 = "sha256-HDCSynk7tnACygIsQSqsq7eaMpfucAXjt8yRsecWbSI=";
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "msphpsql";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aB6G+k8A9wsXTW5yo9ofhuIEvz2xDeZk6Qr6lp8J43U=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/source/sqlsrv";
+
+  # Upstream's source/packagize.sh copies the shared sources into each extension
+  postUnpack = ''
+    cp -r --no-preserve=mode ${finalAttrs.src.name}/source/shared "$sourceRoot"/shared
+  '';
 
   buildInputs = [ unixodbc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   meta = {
-    broken = lib.versionAtLeast php.version "8.6";
+    broken = lib.versionOlder php.version "8.4";
+    changelog = "https://github.com/microsoft/msphpsql/releases/tag/v${finalAttrs.version}";
     description = "Microsoft Drivers for PHP for SQL Server";
     license = lib.licenses.mit;
-    homepage = "https://github.com/Microsoft/msphpsql";
+    homepage = "https://github.com/microsoft/msphpsql";
     teams = [ lib.teams.php ];
   };
-}
+})
