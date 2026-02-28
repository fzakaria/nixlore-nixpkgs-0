From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.{rest-nvim,xml2lua}: mark broken on 5.5
Date: Sat, 28 Feb 2026 17:19:35 +0000
Message-ID: <495260.patch.a03d1b7b55b7@nixpkgs.nixlore.dev>
In-Reply-To: <495260@nixpkgs.nixlore.dev>
References: <495260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495260/commits/a03d1b7b55b719dab1247f2e6923f52a1e665341
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/development/lua-modules/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 757fac610bf9..f74de4b66ad5 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -963,6 +963,7 @@ in
 
   rest-nvim = prev.rest-nvim.overrideAttrs {
     strictDeps = false;
+    meta.broken = luaAtLeast "5.5";
   };
 
   rocks-dev-nvim = prev.rocks-dev-nvim.overrideAttrs {
@@ -1139,5 +1140,9 @@ in
     '';
   });
 
+  xml2lua = prev.xml2lua.overrideAttrs {
+    meta.broken = luaAtLeast "5.5";
+  };
+
   # keep-sorted end
 }
