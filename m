From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb: restore GSSAPI authentication plugins
Date: Fri, 11 Dec 2026 09:59:55 +0000
Message-ID: <600720.patch.c9b1fcbe9f33@nixpkgs.nixlore.dev>
In-Reply-To: <600720@nixpkgs.nixlore.dev>
References: <600720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600720/commits/c9b1fcbe9f33730197d2d9b264f385aa3d419d01
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 44f3ff5242d3 enabled strictDeps, FindGSSAPI.cmake no longer finds
krb5-config on PATH, and auth_gssapi.so and auth_gssapi_client.so are
missing from the output on Linux.  Pass KRB5_CONFIG explicitly.
---
 pkgs/servers/sql/mariadb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index f3837cb54eed..2413171fa1ae 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -184,6 +184,11 @@ let
           # workaround for https://jira.mariadb.org/browse/MDEV-29925
           "-Dhave_C__Wl___as_needed="
         ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [
+          # FindGSSAPI.cmake looks for krb5-config with find_program, which only searches the build
+          # platform's PATH under strictDeps, so point it at the host libkrb5 explicitly.
+          "-DKRB5_CONFIG=${lib.getExe' (lib.getDev libkrb5) "krb5-config"}"
+        ]
         ++ lib.optionals isCross [
           # revisit this if nixpkgs supports any architecture whose stack grows upwards
           "-DSTACK_DIRECTION=-1"
