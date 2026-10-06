From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luaPackages.lgi: support Lua 5.4 and 5.5
Date: Tue, 06 Oct 2026 21:38:30 +0000
Message-ID: <571064.patch.628d5b4125c4@nixpkgs.nixlore.dev>
In-Reply-To: <571064@nixpkgs.nixlore.dev>
References: <571064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571064/commits/628d5b4125c410ceb5ad7a3f3106393d078f6a99
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgi 0.9.2 is still the latest release. It does not compile against Lua
5.4, where lua_resume() gained an argument, and on Lua 5.5 its Lua code
assigns to for-loop control variables, which are now read-only. Both
are fixed upstream but unreleased.

Backport the two fixes and stop marking Lua 5.4 and newer as broken.
The patches can be dropped with the next lgi release.

https://github.com/lgi-devs/lgi/pull/249
https://github.com/lgi-devs/lgi/pull/359

Assisted-by: Claude (Opus 5.5)
---
 pkgs/development/lua-modules/overrides.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 83844b8c2759..2c0b2c529c91 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -318,6 +318,20 @@ in
       # https://github.com/lgi-devs/lgi/pull/361
       # https://github.com/NixOS/nixpkgs/issues/523345
       ./lgi/glib-2.88.patch
+
+      # Lua 5.4 and 5.5 support, unreleased since 0.9.2; drop with the next release.
+      # https://github.com/lgi-devs/lgi/pull/249
+      (fetchpatch {
+        name = "lgi-lua-5.4-lua_resume.patch";
+        url = "https://github.com/lgi-devs/lgi/commit/5cfd42c386d3adae6d211fbb4011179c3c141b04.patch";
+        hash = "sha256-lpCkRzLy5V540COJkQatjCVR2Y/ThcgswgwxWpmLcyM=";
+      })
+      # https://github.com/lgi-devs/lgi/pull/359
+      (fetchpatch {
+        name = "lgi-lua-5.5-loop-variable.patch";
+        url = "https://github.com/lgi-devs/lgi/commit/1953ef7f9178671c4ef878ecf2482da6eb493251.patch";
+        hash = "sha256-gwcf4sb6mugohcWq2C3sc8L3BDS3QCGmNhLHUkz8+/k=";
+      })
     ];
 
     # https://github.com/lgi-devs/lgi/pull/300
@@ -330,12 +344,6 @@ in
     preConfigure = ''
       make rock
     '';
-
-    # Lua 5.4 support is experimental at the moment, see
-    # https://github.com/lgi-devs/lgi/pull/249
-    meta = (old.meta or { }) // {
-      broken = luaOlder "5.1" || luaAtLeast "5.4";
-    };
   });
 
   ljsyscall = prev.ljsyscall.overrideAttrs (old: rec {
