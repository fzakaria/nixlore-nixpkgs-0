From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lux-lua: fix x86 darwin build
Date: Mon, 09 Feb 2026 22:10:19 +0000
Message-ID: <488884.patch.be044264eaec@nixpkgs.nixlore.dev>
In-Reply-To: <488884@nixpkgs.nixlore.dev>
References: <488884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488884/commits/be044264eaecb02f7c6f69372cf5ef6e19a01028
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow undefined symbols for mlua

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/development/lua-modules/lux-lua.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
index 316cdc021e31..2cf916e418f8 100644
--- a/pkgs/development/lua-modules/lux-lua.nix
+++ b/pkgs/development/lua-modules/lux-lua.nix
@@ -13,6 +13,7 @@
   pkg-config,
   rustPlatform,
   toLuaModule,
+  stdenv,
 }:
 let
   luaMajorMinor = lib.take 2 (lib.splitVersion lua.version);
@@ -62,6 +63,8 @@ toLuaModule (
       LIBGIT2_NO_VENDOR = 1;
       LIBSSH2_SYS_USE_PKG_CONFIG = 1;
       LUX_SKIP_IMPURE_TESTS = 1; # Disable impure unit tests
+      # Allow undefined symbols on Darwin - they must be provided by the Lua runtime
+      RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
     };
 
     buildPhase = ''
