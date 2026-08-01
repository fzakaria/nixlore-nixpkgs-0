From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Sat, 01 Aug 2026 04:17:40 +0000
Message-ID: <547964.patch.a1e099ed2f26@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964/commits/a1e099ed2f266175c23506d1da8f054e050d6109
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 0bbadc0ac269..88536d3e13e6 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -887,6 +887,15 @@ in
     };
   });
 
+  markdown = prev.markdown.overrideAttrs (old: {
+    # loosen upper bounds to allow 5.4
+    # https://github.com/mpeterv/markdown/pull/7
+    postConfigure = ''
+      substituteInPlace $rockspecFilename --replace-fail 'lua >= 5.1, < 5.4' 'lua >= 5.1, < 5.5'
+    '';
+    meta.broken = luaOlder "5.1" || luaAtLeast "5.5";
+  });
+
   mpack = prev.mpack.overrideAttrs (drv: {
     buildInputs = (drv.buildInputs or [ ]) ++ [ libmpack ];
     env = {
