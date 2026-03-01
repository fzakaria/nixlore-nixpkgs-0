From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] devpi-server: wrap package with plugins
Date: Sun, 01 Mar 2026 23:08:34 +0000
Message-ID: <495637.patch.b3f02b0c5b8b@nixpkgs.nixlore.dev>
In-Reply-To: <495637@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637/commits/b3f02b0c5b8b0ee0de257a5fa7ba873d98fc21c4
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces `extraPackages` argument so optional plugins (and additional
packages can be utilized by devpi-server).
---
 pkgs/by-name/de/devpi-server/package.nix | 29 +++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/devpi-server/package.nix b/pkgs/by-name/de/devpi-server/package.nix
index b96d19abebf7..f8d0b00ca959 100644
--- a/pkgs/by-name/de/devpi-server/package.nix
+++ b/pkgs/by-name/de/devpi-server/package.nix
@@ -1,4 +1,27 @@
-{ python3Packages }:
+{
+  lib,
+  python3,
+  runCommand,
+  # configurable options
+  extraPackages ? (ps: [ ]),
+}:
 
-with python3Packages;
-toPythonApplication devpi-server
+let
+  pythonEnv = python3.withPackages (ps: [ ps.devpi-server ] ++ extraPackages ps);
+  server = python3.pkgs.devpi-server;
+in
+runCommand "devpi-${server.version}"
+  {
+    inherit (server)
+      pname
+      version
+      meta
+      passthru
+      ;
+  }
+  ''
+    mkdir -p $out/bin
+    for bin in ${lib.getBin server}/bin/*; do
+      ln -s ${pythonEnv}/bin/$(basename "$bin") $out/bin/
+    done
+  ''
