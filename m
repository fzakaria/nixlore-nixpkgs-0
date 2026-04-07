From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.ltreesitter{,-ts}: move env variables into env for structuredAttrs
Date: Tue, 07 Apr 2026 12:46:47 +0000
Message-ID: <507593.patch.7d4b9e18749c@nixpkgs.nixlore.dev>
In-Reply-To: <507593@nixpkgs.nixlore.dev>
References: <507593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507593/commits/7d4b9e18749c1179739525d157dc769993a23a78
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index be5a0eed1001..ffe1e4dc96aa 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -450,8 +450,10 @@ in
         --replace-fail '"tree-sitter/lib/include",' '"${tree-sitter}/include"' \
         --replace-fail '"tree-sitter/lib/src"' ""
     '';
-    NIX_CFLAGS_COMPILE = "-I${tree-sitter}/include";
-    NIX_LDFLAGS = "-L${tree-sitter}/lib -ltree-sitter";
+    env = old.env // {
+      NIX_CFLAGS_COMPILE = "-I${tree-sitter}/include";
+      NIX_LDFLAGS = "-L${tree-sitter}/lib -ltree-sitter";
+    };
   });
 
   ltreesitter-ts = prev.ltreesitter-ts.overrideAttrs (old: {
@@ -465,8 +467,10 @@ in
       hash = "sha256-hKM5HQU7A08mA004ZMV7hIVq/2WR3KocMatnTplM8uU=";
     };
     nativeBuildInputs = old.nativeBuildInputs ++ [ icu ];
-    NIX_CFLAGS_COMPILE = "-I${lib.getDev icu}/include";
-    NIX_LDFLAGS = "-L${lib.getLib icu}/lib -licuuc -licui18n -licudata";
+    env = old.env // {
+      NIX_CFLAGS_COMPILE = "-I${lib.getDev icu}/include";
+      NIX_LDFLAGS = "-L${lib.getLib icu}/lib -licuuc -licui18n -licudata";
+    };
   });
 
   lua-cmsgpack = prev.lua-cmsgpack.overrideAttrs {
