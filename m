From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrapLuaHook: move makeWrapper to propagatedNativeBuildInputs
Date: Wed, 22 Jul 2026 04:02:13 +0000
Message-ID: <544426.patch.d4fe9e1abde4@nixpkgs.nixlore.dev>
In-Reply-To: <544426@nixpkgs.nixlore.dev>
References: <544426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544426/commits/d4fe9e1abde42482fbbb26102d5595e2b981e93f
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/wrap-lua.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/lua-5/wrap-lua.nix b/pkgs/development/interpreters/lua-5/wrap-lua.nix
index 373cf3444526..f057a2321d07 100644
--- a/pkgs/development/interpreters/lua-5/wrap-lua.nix
+++ b/pkgs/development/interpreters/lua-5/wrap-lua.nix
@@ -9,7 +9,7 @@
 # imported as wrapLua in lua-packages.nix and passed to build-lua-derivation to be used as buildInput
 makeSetupHook {
   name = "wrap-lua-hook";
-  propagatedBuildInputs = [ makeWrapper ];
+  propagatedNativeBuildInputs = [ makeWrapper ];
   substitutions.luaBuild = lua.luaOnBuildForHost;
   substitutions.luaHost = lua.luaOnHostForHost;
   substitutions.luarocksBuild = lua.luaOnBuildForHost.pkgs.luarocks_bootstrap;
