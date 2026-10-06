From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.luacheck: fix startup with Lua 5.5
Date: Tue, 06 Oct 2026 21:38:25 +0000
Message-ID: <571062.patch.a03e8443b173@nixpkgs.nixlore.dev>
In-Reply-To: <571062@nixpkgs.nixlore.dev>
References: <571062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571062/commits/a03e8443b1731d907924b6d529a34cd28c78bd5c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lua 5.5 makes for-loop control variables read-only. luacheck 1.2.0
assigns to one while loading its standards, so every run under Lua 5.5
fails with "attempt to assign to const variable 'field_name'".

Backport the upstream fix. It is on master but not in a release yet;
the patch can be dropped with the next luacheck release.

https://github.com/lunarmodules/luacheck/issues/147
https://github.com/lunarmodules/luacheck/commit/eea104d82fa66f27df2a7d900b3c271a6ca122ac

Assisted-by: Claude (Opus 5.5)
---
 pkgs/development/lua-modules/overrides.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 83844b8c2759..52318a48cbb1 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -577,6 +577,17 @@ in
   });
 
   luacheck = prev.luacheck.overrideAttrs (old: {
+    patches = [
+      # Lua 5.5 makes for-loop control variables read-only, so 1.2.0 fails at
+      # startup. Fixed on master but unreleased; drop with the next release.
+      # https://github.com/lunarmodules/luacheck/issues/147
+      (fetchpatch {
+        name = "luacheck-lua-5.5-loop-variable.patch";
+        url = "https://github.com/lunarmodules/luacheck/commit/eea104d82fa66f27df2a7d900b3c271a6ca122ac.patch";
+        hash = "sha256-0dVg3su1gvx8bnxFrpWknP38OGCUjoCiKdwAfhFB7hI=";
+      })
+    ];
+
     meta = old.meta // {
       mainProgram = "luacheck";
     };
