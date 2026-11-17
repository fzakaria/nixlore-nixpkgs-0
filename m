From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.lua-resty-http: add lua-resty-string to fix runtime
Date: Tue, 17 Nov 2026 06:43:24 +0000
Message-ID: <589353.patch.b76a6119097b@nixpkgs.nixlore.dev>
In-Reply-To: <589353@nixpkgs.nixlore.dev>
References: <589353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589353/commits/b76a6119097bbdf8d818e4f38a0d326976b2d1a4
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lua-resty-string is actually required [^1], but not part of LuaRocks and
not in lua-resty-http's rockspec

[^1]: https://github.com/ledgetech/lua-resty-http/blob/v0.18.0/lib/resty/http_connect.lua#L8
---
 pkgs/development/lua-modules/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index b7b5875aeb92..4c2957c1c69d 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -545,6 +545,13 @@ in
     '';
   };
 
+  lua-resty-http = prev.lua-resty-http.overrideAttrs (old: {
+    # https://github.com/ledgetech/lua-resty-http/issues/352
+    propagatedBuildInputs = old.propagatedBuildInputs ++ [
+      final.lua-resty-string
+    ];
+  });
+
   lua-resty-jwt = prev.lua-resty-jwt.overrideAttrs (old: {
     src = old.src.override {
       fetchSubmodules = true;
