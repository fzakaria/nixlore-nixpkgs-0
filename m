From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.lua-resty-string: init at 0.19
Date: Tue, 17 Nov 2026 06:43:23 +0000
Message-ID: <589353.patch.98953fe85358@nixpkgs.nixlore.dev>
In-Reply-To: <589353@nixpkgs.nixlore.dev>
References: <589353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589353/commits/98953fe853581212471dfcf15e23109f688f813d
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 44464049bb85..077a3ec34968 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -186,6 +186,28 @@ rec {
     }
   ) { };
 
+  lua-resty-string = callPackage (
+    { fetchFromGitHub }:
+    buildLuaPackage rec {
+      pname = "lua-resty-string";
+      version = "0.19";
+
+      src = fetchFromGitHub {
+        owner = "openresty";
+        repo = "lua-resty-string";
+        rev = "v${version}";
+        hash = "sha256-AMZo93bf8OJlOyqoCl6htzj67xP94oIru9ec+l5SVEo=";
+      };
+
+      meta = {
+        description = "String utilities and common hash functions for ngx_lua and LuaJIT";
+        homepage = "https://github.com/openresty/lua-resty-string";
+        license = lib.licenses.bsd2;
+        maintainers = [ lib.maintainers.leona ];
+      };
+    }
+  ) { };
+
   lua-resty-lrucache = callPackage (
     { fetchFromGitHub }:
     buildLuaPackage rec {
