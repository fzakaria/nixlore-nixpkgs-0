From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lua-resty-hmac-ffi: init at 0.06-1
Date: Wed, 28 Jan 2026 06:37:11 +0000
Message-ID: <484635.patch.082513d381ec@nixpkgs.nixlore.dev>
In-Reply-To: <484635@nixpkgs.nixlore.dev>
References: <484635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484635/commits/082513d381ecf64424798f55915842477f665aaa
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv     |  1 +
 .../lua-modules/generated-packages.nix        | 31 +++++++++++++++++++
 2 files changed, 32 insertions(+)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index 877e97fd2aed..6f007b6293ef 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -57,6 +57,7 @@ lua-iconv,,,,7.0.0,,
 lua-lsp,,,,,,
 lua-messagepack,,,,,,
 lua-protobuf,,,,,,lockejan
+lua-resty-hmac-ffi,https://raw.githubusercontent.com/jkeys089/lua-resty-hmac/master/rockspec/lua-resty-hmac-ffi-0.06-1.rockspec,,,,5.1,"de11n despsyched"
 lua-resty-http,,,,,,
 lua-resty-jwt,,,,,,
 lua-resty-openidc,,,,,,
diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index cb1189466280..701b2ecf3aa6 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1899,6 +1899,37 @@ final: prev: {
     }
   ) { };
 
+  lua-resty-hmac-ffi = callPackage (
+    {
+      buildLuarocksPackage,
+      fetchFromGitHub,
+      lua,
+    }:
+    buildLuarocksPackage {
+      pname = "lua-resty-hmac-ffi";
+      version = "0.06-1";
+
+      src = fetchFromGitHub {
+        owner = "jkeys089";
+        repo = "lua-resty-hmac";
+        rev = "0.06-1";
+        hash = "sha256-CdYps8gqJqa0UzvZ8CsesEyBIb3rr0ZD+ugCr5P96NM=";
+      };
+
+      disabled = lua.luaversion != "5.1";
+
+      meta = {
+        homepage = "https://github.com/jkeys089/lua-resty-hmac";
+        description = "HMAC functions for ngx_lua and LuaJIT";
+        maintainers = with lib.maintainers; [
+          de11n
+          despsyched
+        ];
+        license.fullName = "BSD-2-Clause License";
+      };
+    }
+  ) { };
+
   lua-resty-http = callPackage (
     {
       buildLuarocksPackage,
