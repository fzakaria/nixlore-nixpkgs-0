From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] luaPackages.std-normalize: 2.0.4-1 -> 3-1
Date: Sat, 24 Oct 2026 04:46:50 +0000
Message-ID: <578168.patch.1852f053c32c@nixpkgs.nixlore.dev>
In-Reply-To: <578168@nixpkgs.nixlore.dev>
References: <578168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578168/commits/1852f053c32c6afb0c3354e7f5c011b0f0ddba68
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced its Makefile with build-aux/luke, which the 3-1
rockspec runs through the command build type. The override that ran
`make all` to generate version.lua now fails, and luke generates that
file from version.lua.in itself, so drop the override.

The new rockspec also drops std._debug, which std.normalize now loads
optionally through pcall, and ldoc, since releases ship prebuilt
documentation.
---
 .../development/lua-modules/generated-packages.nix | 14 +++++---------
 pkgs/development/lua-modules/overrides.nix         |  7 -------
 2 files changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index a54895c5099a..bd261d4899c1 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6148,27 +6148,23 @@ final: prev: {
       buildLuarocksPackage,
       fetchurl,
       fetchzip,
-      ldoc,
       luaAtLeast,
       luaOlder,
-      std-_debug,
     }:
     buildLuarocksPackage {
       pname = "std.normalize";
-      version = "2.0.4-1";
+      version = "3-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/std.normalize-2.0.4-1.rockspec";
-          sha256 = "0w53z4430hd722jbdr1p93k8fllqlrbvmyvp7w034l7ziqv3zbdj";
+          url = "mirror://luarocks/std.normalize-3-1.rockspec";
+          sha256 = "0b1f570ccidj85c2xp1zzkr5s808ff68absp2f95az25bzzaignc";
         }).outPath;
       src = fetchzip {
-        url = "http://github.com/lua-stdlib/normalize/archive/v2.0.4.zip";
-        sha256 = "0my9q65a4pgmjd88b8ljc53x0wp1aq19b19inahk304q6ay92whq";
+        url = "https://github.com/lua-stdlib/normalize/archive/v3.zip";
+        sha256 = "0iqmbkk5180pdn6d4j3lnv6iljlfv2ddkiwv7549n7pbmfx8ixs4";
       };
 
       disabled = luaOlder "5.1" || luaAtLeast "5.6";
-      nativeBuildInputs = [ ldoc ];
-      propagatedBuildInputs = [ std-_debug ];
 
       meta = {
         homepage = "https://lua-stdlib.github.io/normalize";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index acf9edfef2c5..03c63a795d6f 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -1215,13 +1215,6 @@ in
     '';
   };
 
-  std-normalize = prev.std-normalize.overrideAttrs {
-    # run make to generate lib/std/_debug/version.lua
-    preConfigure = ''
-      make all
-    '';
-  };
-
   teal-language-server = prev.teal-language-server.overrideAttrs (old: {
     # Relax lockfile-pinned deps (e.g. luafilesystem 1.8.0-1) so nixpkgs
     # packaged versions can satisfy dependencies.
