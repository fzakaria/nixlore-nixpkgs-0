From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mudlet: remove the PipeWire library path workaround
Date: Sat, 03 Oct 2026 14:39:35 +0000
Message-ID: <569859.patch.21d0144d21ac@nixpkgs.nixlore.dev>
In-Reply-To: <569859@nixpkgs.nixlore.dev>
References: <569859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569859/commits/21d0144d21ac3a2bad2bfddb84b974caddc1f108
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QtMultimedia now resolves its PipeWire library directly. Remove the duplicate application wrapper provision while retaining unrelated runtime paths.
---
 pkgs/by-name/mu/mudlet/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/mudlet/package.nix b/pkgs/by-name/mu/mudlet/package.nix
index 7203a47a2ce6..a9469de076dd 100644
--- a/pkgs/by-name/mu/mudlet/package.nix
+++ b/pkgs/by-name/mu/mudlet/package.nix
@@ -15,7 +15,6 @@
   libsecret,
   libzip,
   lua5_1,
-  pipewire,
   pugixml,
   qt6Packages,
   yajl,
@@ -94,11 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     qtWrapperArgs+=(--set LUA_CPATH "${luaEnv}/lib/lua/${lua5_1.luaversion}/?.so")
     qtWrapperArgs+=(--prefix LUA_PATH : "$NIX_LUA_PATH")
-    qtWrapperArgs+=(--prefix ${libPathVar} : "${
-      lib.makeLibraryPath (
-        lib.optional stdenv.hostPlatform.isLinux pipewire ++ lib.optional withDiscordRpc discord-rpc
-      )
-    }")
+    ${lib.optionalString withDiscordRpc ''
+      qtWrapperArgs+=(--prefix ${libPathVar} : "${lib.makeLibraryPath [ discord-rpc ]}")
+    ''}
     qtWrapperArgs+=(--chdir "$out")
   '';
 
