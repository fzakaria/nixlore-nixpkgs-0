From: "Thomas Gerbet" <thomas.gerbet@3ds.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua: compute LUA_PATH/LUA_CPATH used in makeWrapper with Nix directly
Date: Thu, 17 Sep 2026 12:52:45 +0000
Message-ID: <564206.patch.e9414e05c6c0@nixpkgs.nixlore.dev>
In-Reply-To: <564206@nixpkgs.nixlore.dev>
References: <564206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564206/commits/e9414e05c6c0828f3f8aace6211612b2a861fabf
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing way was generating a path looking like this `;;path`
tripping the recently introduced protection in `makeBinaryWrapper`.

This should resolve the neovim build issue reported in
https://github.com/NixOS/nixpkgs/pull/548442#issuecomment-5709248256
---
 pkgs/development/interpreters/lua-5/wrapper.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/wrapper.nix b/pkgs/development/interpreters/lua-5/wrapper.nix
index 09399efc95ca..15599c521855 100644
--- a/pkgs/development/interpreters/lua-5/wrapper.nix
+++ b/pkgs/development/interpreters/lua-5/wrapper.nix
@@ -51,9 +51,13 @@ let
                   nix_debug "Making wrapper $prg"
                   makeWrapper "$path/bin/$prg" "$out/bin/$prg" \
                     --set-default LUA_PATH ";;" \
-                    --suffix LUA_PATH ';' "$LUA_PATH" \
+                    --suffix LUA_PATH ';' "${
+                      lib.concatMapStringsSep ";" (x: "$out/${x}") lua.pkgs.luaLib.luaPathList
+                    }" \
                     --set-default LUA_CPATH ";;" \
-                    --suffix LUA_CPATH ';' "$LUA_CPATH" \
+                    --suffix LUA_CPATH ';' "${
+                      lib.concatMapStringsSep ";" (x: "$out/${x}") lua.pkgs.luaLib.luaCPathList
+                    }" \
                     ${lib.concatStringsSep " " makeWrapperArgs}
                 fi
               fi
