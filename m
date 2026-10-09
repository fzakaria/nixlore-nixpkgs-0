From: "emily-lavender" <emily@foggy.city>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] luaPackages.fennel: convert to warning alias to fennel
Date: Fri, 09 Oct 2026 07:37:22 +0000
Message-ID: <572037.patch.f492fd6c9dd5@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037/commits/f492fd6c9dd526549ac51c8d272dc40cc195c5b3
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 -
 .../lua-modules/generated-packages.nix        | 34 -------------------
 pkgs/top-level/lua-packages.nix               |  4 +++
 3 files changed, 4 insertions(+), 35 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 219de5e4eaee..58261e8e2317 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -24,7 +24,6 @@ dkjson,,,,,,
 enet,,,,,,ulysseszhan
 etlua,,,,,,ulysseszhan
 fallo,,,,,,mrcjkb
-fennel,,,,,,misterio77
 fidget.nvim,,,,,5.1,mrcjkb
 fifo,,,,,,
 fluent,,,,,,alerque
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index b8357f642fa2..025532d07edc 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -952,40 +952,6 @@ final: prev: {
     }
   ) { };
 
-  fennel = callPackage (
-    {
-      buildLuarocksPackage,
-      fetchFromGitHub,
-      fetchurl,
-      luaOlder,
-    }:
-    buildLuarocksPackage {
-      pname = "fennel";
-      version = "1.6.1-1";
-      knownRockspec =
-        (fetchurl {
-          url = "mirror://luarocks/fennel-1.6.1-1.rockspec";
-          sha256 = "1r6sn77f321k7i4ch4n02k0l1q0dlpdgifchpxzknwknir1bvmnk";
-        }).outPath;
-      src = fetchFromGitHub {
-        owner = "bakpakin";
-        repo = "Fennel";
-        tag = "1.6.1";
-        hash = "sha256-MLXLkRKlxqvEOogM5I4uHxnlRLjK8Pbeq9b1+kAgqFg=";
-      };
-
-      disabled = luaOlder "5.1";
-
-      meta = {
-        homepage = "https://fennel-lang.org";
-        maintainers = with lib.maintainers; [ misterio77 ];
-        license = lib.licenses.mit;
-        description = "A lisp that compiles to Lua";
-        longDescription = "Get your parens on--write macros and homoiconic code on the Lua runtime!";
-      };
-    }
-  ) { };
-
   fidget-nvim = callPackage (
     {
       buildLuarocksPackage,
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 44464049bb85..4fb7157a16fb 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -111,6 +111,10 @@ rec {
     }
   ) { };
 
+  fennel = lib.dontDistribute (
+    lib.warnOnInstantiate "`luaPackages.fennel` was moved to `fennel`. Specifying a lua version for the compiler should not be necessary" pkgs.fennel
+  ); # Added 2026-10-08
+
   image-nvim = callPackage ../development/lua-modules/image-nvim { };
 
   json = callPackage ../development/lua-modules/json { };
