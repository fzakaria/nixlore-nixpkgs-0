From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lua,luajit: add meta.identifier.cpeParts
Date: Wed, 14 Oct 2026 03:35:06 +0000
Message-ID: <573867.patch.9a7c21463abb@nixpkgs.nixlore.dev>
In-Reply-To: <573867@nixpkgs.nixlore.dev>
References: <573867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573867/commits/9a7c21463abb831c88aa385c0e4e09f17a1b485c
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/interpreter.nix | 1 +
 pkgs/development/interpreters/luajit/default.nix    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/lua-5/interpreter.nix b/pkgs/development/interpreters/lua-5/interpreter.nix
index 16e83c496f80..93966ec3b1f7 100644
--- a/pkgs/development/interpreters/lua-5/interpreter.nix
+++ b/pkgs/development/interpreters/lua-5/interpreter.nix
@@ -237,6 +237,7 @@ stdenv.mkDerivation (
       mainProgram = "lua";
       license = lib.licenses.mit;
       platforms = lib.platforms.unix;
+      identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "lua" finalAttrs.version;
     };
   }
 )
diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index fede20472a1e..3c6c675c9605 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -182,6 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
         vcunat
         lblasc
       ];
+      identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "luajit" finalAttrs.version;
     }
     // extraMeta;
 })
