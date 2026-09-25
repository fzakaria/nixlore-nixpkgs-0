From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: add buildstream-plugins-community as optional extra
Date: Fri, 25 Sep 2026 14:22:52 +0000
Message-ID: <566865.patch.08dd5b784d7d@nixpkgs.nixlore.dev>
In-Reply-To: <566865@nixpkgs.nixlore.dev>
References: <566865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566865/commits/08dd5b784d7d9f3c654b705f77d54324ed7fffcb
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildstream/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 16cd4db146ff..debaafc37eb3 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -21,6 +21,7 @@
 
   # Optional features
   enableBuildstreamPlugins ? true,
+  enableBuildstreamPluginsCommunity ? true,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -59,8 +60,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ruamel-yaml-clib
     ujson
   ])
-  ++ lib.optionals enableBuildstreamPlugins [
+  ++ lib.optional enableBuildstreamPlugins [
     python3Packages.buildstream-plugins
+  ]
+  ++ lib.optional enableBuildstreamPluginsCommunity [
+    python3Packages.buildstream-plugins-community
   ];
 
   nativeBuildInputs = [
