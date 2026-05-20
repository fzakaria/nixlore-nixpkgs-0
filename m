From: "Birdee" <85372418+BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.osenv: init at 1.1.2
Date: Wed, 20 May 2026 21:08:02 +0000
Message-ID: <522382.patch.6495bb5c121f@nixpkgs.nixlore.dev>
In-Reply-To: <522382@nixpkgs.nixlore.dev>
References: <522382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522382/commits/6495bb5c121f5c764bc93983e4b8a9395a76ff75
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `vim.env` polyfill with extra features.
---
 .../lua-modules/generated-packages.nix        | 35 +++++++++++++++++++
 pkgs/development/lua-modules/overrides.nix    | 13 +++++++
 2 files changed, 48 insertions(+)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 97a992d11795..336607277d27 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -5065,6 +5065,41 @@ final: prev: {
     }
   ) { };
 
+  osenv = callPackage (
+    {
+      buildLuarocksPackage,
+      fetchurl,
+      fetchzip,
+      luaOlder,
+    }:
+    buildLuarocksPackage {
+      pname = "osenv";
+      version = "1.1.2-1";
+      knownRockspec =
+        (fetchurl {
+          url = "mirror://luarocks/osenv-1.1.2-1.rockspec";
+          sha256 = "1sss100xvwzxlblsbyhqxszgy9b1q1j07cvykd4khiy31pdsa1c1";
+        }).outPath;
+      src = fetchzip {
+        url = "https://github.com/BirdeeHub/lua-osenv/archive/v1.1.2.zip";
+        sha256 = "0rd795hplg52wllx39iykg3hjyrg48kfx4dvcc4zzna912qzsbca";
+      };
+
+      disabled = luaOlder "5.1";
+
+      meta = {
+        homepage = "https://github.com/BirdeeHub/lua-osenv";
+        license.fullName = "MIT";
+        maintainers = [ lib.maintainers.birdee ];
+        description = "Manage lua process environment, vim.env polyfill with extra features";
+        longDescription = ''
+          os.getenv gets values from the process environment.
+          But how do you set them?
+          require('osenv').MY_VAR = "MY_VALUE"'';
+      };
+    }
+  ) { };
+
   papis-nvim = callPackage (
     {
       buildLuarocksPackage,
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 75d7668c6a7c..80c079d6ac51 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -1010,6 +1010,19 @@ in
     '';
   };
 
+  osenv = prev.osenv.overrideAttrs (old: {
+    # compiled C module needs to be built before checks can be ran
+    checkPhase = ''
+      runHook preCheck
+      runHook postCheck
+    '';
+    installCheckPhase = ''
+      runHook preInstallCheck
+      luarocks test
+      runHook postInstallCheck
+    '';
+  });
+
   plenary-nvim = prev.plenary-nvim.overrideAttrs {
     postPatch = ''
       sed -Ei lua/plenary/curl.lua \
