From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: add mysql-config dependency
Date: Tue, 30 Jun 2026 22:37:10 +0000
Message-ID: <537202.patch.d08d491e5f4a@nixpkgs.nixlore.dev>
In-Reply-To: <537202@nixpkgs.nixlore.dev>
References: <537202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537202/commits/d08d491e5f4ab10b9ac8f2f087fa2ef2e8503896
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required when using `withMySQL` with `strictDeps` set to true.

(cherry picked from commit 6316ae4c30ec956a32ad8e5b588fbfceabb6f76f)
---
 pkgs/by-name/do/dovecot/generic.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 7c6c2768f505..40326745401c 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -7,6 +7,7 @@
   autoreconfHook,
   stdenv,
   lib,
+  buildPackages,
   fetchzip,
   flex,
   bison,
@@ -54,7 +55,20 @@
   withLua ? false,
   lua5_3,
 }:
-
+let
+  # The `nativeBuildInputs` version of `mysql_config` emits headers and libraries for
+  # the build platform, not the host platform; `pkg-config` emits the correct versions.
+  fake_mysql_config = buildPackages.writeShellScriptBin "mysql_config" ''
+    if [ "$1" == "--include" ]; then
+      "$PKG_CONFIG" --cflags mysqlclient
+    elif [ "$1" == "--libs" ]; then
+      "$PKG_CONFIG" --libs mysqlclient
+    else
+      echo "fake_mysql_config: unsupported option: $1" >&2
+      exit 1
+    fi
+  '';
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dovecot";
   inherit version;
@@ -66,7 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ autoreconfHook ];
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ autoreconfHook ]
+  ++ lib.optional (withMySQL && lib.versionOlder version "2.4") fake_mysql_config;
 
   buildInputs = [
     openssl
