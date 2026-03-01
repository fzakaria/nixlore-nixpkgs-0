From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.lua-resty-jwt: use builtin submodule
Date: Sun, 01 Mar 2026 03:54:15 +0000
Message-ID: <495416.patch.fc95857590c6@nixpkgs.nixlore.dev>
In-Reply-To: <495416@nixpkgs.nixlore.dev>
References: <495416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495416/commits/fc95857590c61314064cf299057977b1039c406b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer need override, updater will respect it.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 maintainers/scripts/luarocks-packages.csv           |  2 +-
 pkgs/development/lua-modules/generated-packages.nix |  3 ++-
 pkgs/development/lua-modules/overrides.nix          | 10 ----------
 3 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index ec191e2a78fe..2c7b31220e17 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -57,7 +57,7 @@ lua-lsp,,,,,,
 lua-messagepack,,,,,,
 lua-protobuf,,,,,,lockejan
 lua-resty-http,,,,,,
-lua-resty-jwt,,,,,,
+lua-resty-jwt,,,,,,,true
 lua-resty-openidc,,,,,,
 lua-resty-openssl,,,,,,
 lua-resty-session,,,,,,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 5a03d98ebeea..3a7c829114f4 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1918,7 +1918,8 @@ final: prev: {
         owner = "cdbattags";
         repo = "lua-resty-jwt";
         tag = "v0.2.3";
-        hash = "sha256-m8UbvKk2DR8yCYX9Uv5HjXcZDVyVeRlUKp7UiaN/SkA=";
+        hash = "sha256-5lnr0ka6ijfujiRjqwCPb6jzItXx45FIN8CvhR/KiB8=";
+        fetchSubmodules = true;
       };
 
       disabled = luaOlder "5.1";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 0565937ec763..6df32d8e8152 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -427,16 +427,6 @@ in
     '';
   };
 
-  lua-resty-jwt = prev.lua-resty-jwt.overrideAttrs {
-    src = fetchFromGitHub {
-      owner = "cdbattags";
-      repo = "lua-resty-jwt";
-      rev = "v0.2.3";
-      hash = "sha256-5lnr0ka6ijfujiRjqwCPb6jzItXx45FIN8CvhR/KiB8=";
-      fetchSubmodules = true;
-    };
-  };
-
   lua-rtoml = prev.lua-rtoml.overrideAttrs (old: {
     strictDeps = false;
 
