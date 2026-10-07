From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] conky: use Lua 5.5
Date: Wed, 07 Oct 2026 15:17:53 +0000
Message-ID: <571361.patch.fd846eefc068@nixpkgs.nixlore.dev>
In-Reply-To: <571361@nixpkgs.nixlore.dev>
References: <571361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571361/commits/fd846eefc068b91d2c38e4d053a66fa1eba1c182
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added Lua 5.5 support in 1.23.0 by guarding the GC constants
that Lua 5.5 removed. Its CMake build requires Lua 5.3 or newer with no
upper bound, and builds its vendored tolua++ against the selected Lua.

Drop the assertion that limits the Cairo and Imlib2 bindings to one Lua
version. It dates from 2015, when the bindings were generated with the
system tolua++, which only worked with Lua 5.1; later updates only moved
the pinned version. Conky now builds its vendored tolua++ against the
selected Lua, so the pin no longer guards anything and would reject Lua
5.5.

https://github.com/brndnmtthws/conky/commit/0059bbc3e8dc27b62a627d2b20829140aa705cbd
https://github.com/brndnmtthws/conky/blob/v1.25.3/cmake/ConkyPlatformChecks.cmake#L752

Built on x86_64-linux; upstream CTest passed 46 tests with 3 X11 tests
skipped. The binary and the cairo, imlib2, cairo_xlib and
cairo_imlib2_helper bindings link liblua.so.5.5. A headless console
config loaded all four bindings through require and returned _VERSION
as "Lua 5.5" through ${lua ...}.

Related to NixOS/nixpkgs#570322.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/linux/conky/default.nix | 1 -
 pkgs/top-level/all-packages.nix          | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 3dd68b4445d8..2de17521a6f9 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -82,7 +82,6 @@ assert imlib2Support -> x11Support && imlib2 != null;
 assert luaSupport -> lua != null;
 assert luaImlib2Support -> luaSupport && imlib2Support && toluapp != null;
 assert luaCairoSupport -> luaSupport && toluapp != null && cairo != null;
-assert luaCairoSupport || luaImlib2Support -> lua.luaversion == "5.4";
 
 assert wirelessSupport -> wirelesstools != null;
 assert nvidiaSupport -> libXNVCtrl != null;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 521a1d488ddd..4c71d7d96523 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7562,7 +7562,7 @@ with pkgs;
 
   conky = callPackage ../os-specific/linux/conky (
     {
-      lua = lua5_4;
+      lua = lua5_5;
       inherit (linuxPackages.nvidia_x11.settings) libXNVCtrl;
     }
     // config.conky or { }
