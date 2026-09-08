From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openresty: strip debug info
Date: Tue, 08 Sep 2026 11:58:14 +0000
Message-ID: <561233.patch.403c4bbaeac5@nixpkgs.nixlore.dev>
In-Reply-To: <561233@nixpkgs.nixlore.dev>
References: <561233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561233/commits/403c4bbaeac55d4724e2390d1a27111a134e91df
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openresty installs under $out/nginx, $out/luajit and $out/lualib, none
of which the strip list covers, so its binaries kept their debug info
and the closure pulled in gcc and the -dev output of every dependency.

Assisted-by: Claude:claude-fable-5-1
---
 pkgs/servers/http/nginx/generic.nix     | 13 +++++++------
 pkgs/servers/http/openresty/default.nix |  8 ++++++++
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index fe06551e4b8f..b0503a45e9c0 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -43,6 +43,12 @@ outer@{
   preConfigure ? "",
   preInstall ? "",
   postInstall ? "",
+  stripDebugList ? [
+    "bin"
+    "sbin"
+    "lib"
+    "modules"
+  ],
   meta ? null,
   nginx-doc ? outer.nginx-doc,
   passthru ? { },
@@ -281,12 +287,7 @@ stdenv.mkDerivation {
 
   disallowedReferences = modules;
 
-  stripDebugList = [
-    "bin"
-    "sbin"
-    "lib"
-    "modules"
-  ];
+  inherit stripDebugList;
 
   postInstall =
     let
diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index 4910c45a196a..b13602e410f0 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -72,6 +72,14 @@ callPackage ../nginx/generic.nix args rec {
       --replace-fail "'bin/nginx'" "'$out/bin/nginx'"
   '';
 
+  stripDebugList = [
+    "nginx/bin"
+    "luajit/bin"
+    "luajit/lib"
+    "lualib"
+    "modules"
+  ];
+
   passthru = {
     tests = {
       inherit (nixosTests) openresty-lua;
