From: "Alexander A. Klimov" <alexander.klimov@icinga.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2: cmake -DICINGA2_UNITY_BUILD=OFF
Date: Thu, 03 Apr 2025 13:57:55 +0000
Message-ID: <395772.patch.a5e4ae533340@nixpkgs.nixlore.dev>
In-Reply-To: <395772@nixpkgs.nixlore.dev>
References: <395772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395772/commits/a5e4ae5333406c793ae350d97557a10bcf760f43
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds every single .cpp on its own, but not bundling them requires much less RAM.
---
 pkgs/by-name/ic/icinga2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ic/icinga2/package.nix b/pkgs/by-name/ic/icinga2/package.nix
index e6c869f4e950..e26b22c56eda 100644
--- a/pkgs/by-name/ic/icinga2/package.nix
+++ b/pkgs/by-name/ic/icinga2/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-DMYSQL_LIB=${mariadb-connector-c.out}/lib/mariadb/libmysqlclient.a"
       "-DICINGA2_PLUGINDIR=bin"
       "-DICINGA2_LTO_BUILD=yes"
+      "-DICINGA2_UNITY_BUILD=OFF"
       # Features
       (mkFeatureFlag "MYSQL" withMysql)
       (mkFeatureFlag "PGSQL" withPostgresql)
