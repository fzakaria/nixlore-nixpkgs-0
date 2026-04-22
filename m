From: "Ahmad Raza" <pro.se.ahmad.raza.1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.yalms: init at 0.0.2
Date: Wed, 22 Apr 2026 04:35:44 +0000
Message-ID: <512253.patch.90570dade99f@nixpkgs.nixlore.dev>
In-Reply-To: <512253@nixpkgs.nixlore.dev>
References: <512253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512253/commits/90570dade99fd003d132104670b7af57557365dd
X-GitHub-Login: ar-at-localhost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../editors/vim/plugins/luaPackagePlugins.nix |  1 +
 .../lua-modules/generated-packages.nix        | 35 +++++++++++++++++++
 3 files changed, 37 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 30e305795d40..6a54d95a4d19 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -174,4 +174,5 @@ utf8,,,,,,
 tree-sitter-teal,,,,,,
 vstruct,,,,,,
 vusted,,,,,,
+yalms,,,,,,ar-at-localhost
 xml2lua,,,,,,teto
diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
index b8c8dccb4960..3910264bafa2 100644
--- a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
@@ -45,6 +45,7 @@ let
     "rustaceanvim"
     "telescope-manix"
     "telescope-nvim"
+    "yalms"
     # keep-sorted end
   ];
 in
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 76f07a76156b..a262a4e748bc 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6304,6 +6304,41 @@ final: prev: {
     }
   ) { };
 
+  yalms = callPackage (
+    {
+      buildLuarocksPackage,
+      fetchFromGitHub,
+      fetchurl,
+      luaOlder,
+    }:
+    buildLuarocksPackage {
+      pname = "yalms";
+      version = "0.0.2-1";
+      knownRockspec =
+        (fetchurl {
+          url = "mirror://luarocks/yalms-0.0.2-1.rockspec";
+          sha256 = "100nz8rp268arqmagg5wzdslm39g6gvbapsmqc537axyy4n4217j";
+        }).outPath;
+      src = fetchFromGitHub {
+        owner = "ar-at-localhost";
+        repo = "yalms";
+        tag = "v0.0.2";
+        hash = "sha256-Rm2D1/sAWNY5Qy4xR1ITXXbZ8sE6StXeQNh4XLRBYZc=";
+      };
+
+      disabled = luaOlder "5.1";
+
+      meta = {
+        homepage = "https://github.com/ar-at-localhost/yalms";
+        license.fullName = "GPL-3.0";
+        description = "A library of reusable Lua modules and Neovim plugins for developer experience";
+        longDescription = ''
+          Yalms is a library of reusable Lua modules and high-value Neovim plugins oriented towards user and developer experience. Upcoming plugins include Nixvim Manager to manage Nixvim instances, 
+          Orgonomic to enhance Nvim orgmode, NeoForms to build forms as a buffer, NeoProcess to create and run (visualize) recipes and more. The library will keep growing as new modules are added.'';
+      };
+    }
+  ) { };
+
   xml2lua = callPackage (
     {
       buildLuarocksPackage,
