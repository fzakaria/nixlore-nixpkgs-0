From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyprland-config: use Lua 5.5
Date: Tue, 06 Oct 2026 18:51:06 +0000
Message-ID: <570973.patch.25a2f89ee3f9@nixpkgs.nixlore.dev>
In-Reply-To: <570973@nixpkgs.nixlore.dev>
References: <570973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570973/commits/25a2f89ee3f92ed81ffbe215dafc7c733d80ac8f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hyprland 0.55+ configs are evaluated by Hyprland's embedded Lua, which
nixpkgs builds against lua5_5. load_lua() runs the user's config through
a standalone interpreter, so pinning it to 5.4 meant reading configs with
a different Lua than Hyprland itself uses.

Upstream already probes for lua5.5 first among the versioned names [1],
documents Lua 5.3+ as the requirement [2], and the HYPRLAND_CONFIG_LUA
override is still checked before the patched candidate list [1].

[1] https://github.com/BlueManCZ/hyprland-config/blob/83a898191054f11c3daaa99e24d49c7a83c6dd5a/src/hyprland_config/_lua/_read/_runner.py#L29-L41
[2] https://github.com/BlueManCZ/hyprland-config/blob/83a898191054f11c3daaa99e24d49c7a83c6dd5a/README.md?plain=1#L23

Assisted-by: Claude (Opus 5.5)
Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/development/python-modules/hyprland-config/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hyprland-config/default.nix b/pkgs/development/python-modules/hyprland-config/default.nix
index ce301f11e1f0..f30137d984f6 100644
--- a/pkgs/development/python-modules/hyprland-config/default.nix
+++ b/pkgs/development/python-modules/hyprland-config/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   hatchling,
   hypothesis,
-  lua5_4,
+  lua5_5,
   pytestCheckHook,
 }:
 
@@ -26,14 +26,14 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace src/hyprland_config/_lua/_read/_runner.py \
       --replace-fail '_LUA_BINARY_CANDIDATES = ("lua", "lua5.5", "lua5.4", "lua5.3", "lua5.2")' \
-                     '_LUA_BINARY_CANDIDATES = ("${lib.getExe lua5_4}",)'
+                     '_LUA_BINARY_CANDIDATES = ("${lib.getExe lua5_5}",)'
   '';
 
   build-system = [ hatchling ];
 
   nativeCheckInputs = [
     hypothesis
-    lua5_4 # the test helpers probe PATH for lua/luac themselves
+    lua5_5 # the test helpers probe PATH for lua/luac themselves
     pytestCheckHook
   ];
 
