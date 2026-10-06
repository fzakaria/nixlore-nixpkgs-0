From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86Extensions.sqlsrv: mark broken
Date: Tue, 06 Oct 2026 20:10:16 +0000
Message-ID: <571017.patch.32546ad9fc05@nixpkgs.nixlore.dev>
In-Reply-To: <571017@nixpkgs.nixlore.dev>
References: <571017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571017/commits/32546ad9fc057840fd275e473f1d2bf16e672500
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/sqlsrv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/sqlsrv/default.nix b/pkgs/development/php-packages/sqlsrv/default.nix
index fe2f77e5a245..cc318b7e536f 100644
--- a/pkgs/development/php-packages/sqlsrv/default.nix
+++ b/pkgs/development/php-packages/sqlsrv/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   buildPecl,
   lib,
+  php,
   unixodbc,
   libiconv,
 }:
@@ -14,6 +15,7 @@ buildPecl {
   buildInputs = [ unixodbc ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "Microsoft Drivers for PHP for SQL Server";
     license = lib.licenses.mit;
     homepage = "https://github.com/Microsoft/msphpsql";
