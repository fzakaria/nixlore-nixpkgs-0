From: "Matthieu C." <'886074+teto@users.noreply.github.com'>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.rocks-lazy-nvim: init at 1.2.1-1
Date: Mon, 27 Jul 2026 20:32:40 +0000
Message-ID: <546427.patch.786e534ea478@nixpkgs.nixlore.dev>
In-Reply-To: <546427@nixpkgs.nixlore.dev>
References: <546427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546427/commits/786e534ea4785a1c7c507fdff22c80b2507b0226
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../editors/vim/plugins/luaPackagePlugins.nix |  1 +
 .../lua-modules/generated-packages.nix        | 37 +++++++++++++++++++
 3 files changed, 39 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 7e42800e5db3..3c509e9e2f52 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -156,6 +156,7 @@ rest.nvim,,,,,5.1,teto
 rocks-config.nvim,,,,,5.1,mrcjkb
 rocks-dev.nvim,,,,,5.1,mrcjkb
 rocks-git.nvim,,,,,5.1,mrcjkb
+rocks-lazy.nvim,,,,,,teto
 rocks.nvim,,,,,5.1,mrcjkb
 rtp.nvim,,,,,5.1,mrcjkb
 rustaceanvim,,,,,5.1,mrcjkb
diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
index 4edadc94cdf1..fa48d6500e41 100644
--- a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
+++ b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
@@ -43,6 +43,7 @@ let
     "rocks-config-nvim"
     "rocks-dev-nvim"
     "rocks-git-nvim"
+    "rocks-lazy-nvim"
     "rocks-nvim"
     "rtp-nvim"
     "rustaceanvim"
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 5f2d39d9d66c..6a3a34510422 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -5773,6 +5773,43 @@ final: prev: {
     }
   ) { };
 
+  rocks-lazy-nvim = callPackage (
+    {
+      buildLuarocksPackage,
+      fetchurl,
+      fetchzip,
+      luaOlder,
+      lz-n,
+      rocks-nvim,
+    }:
+    buildLuarocksPackage {
+      pname = "rocks-lazy.nvim";
+      version = "1.2.1-1";
+      knownRockspec =
+        (fetchurl {
+          url = "mirror://luarocks/rocks-lazy.nvim-1.2.1-1.rockspec";
+          sha256 = "11xd46bf2zmd8x5xdkp0j4x1n2g20wczzq29sb90wp1vk6srmpgh";
+        }).outPath;
+      src = fetchzip {
+        url = "https://github.com/nvim-neorocks/rocks-lazy.nvim/archive/v1.2.1.zip";
+        sha256 = "0cccxaqfr943qw06491f799q5czb2rhjcy9swf9zmv9s26zl19bw";
+      };
+
+      disabled = luaOlder "5.1";
+      propagatedBuildInputs = [
+        lz-n
+        rocks-nvim
+      ];
+
+      meta = {
+        homepage = "https://github.com/nvim-neorocks/rocks-lazy.nvim";
+        maintainers = with lib.maintainers; [ teto ];
+        license = lib.licenses.gpl3Only;
+        description = ":sloth: A lazy-loading module for rocks.nvim";
+      };
+    }
+  ) { };
+
   rocks-nvim = callPackage (
     {
       buildLuarocksPackage,
