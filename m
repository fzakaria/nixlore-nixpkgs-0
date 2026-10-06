From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.mpv-webm: build with Lua 5.5 moonscript
Date: Tue, 06 Oct 2026 18:51:09 +0000
Message-ID: <570974.patch.9f94e093432a@nixpkgs.nixlore.dev>
In-Reply-To: <570974@nixpkgs.nixlore.dev>
References: <570974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570974/commits/9f94e093432a2860fdce24cebaf33916e172cde5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moonscript is only a build-time compiler here: `make` runs moonc to turn
the MoonScript sources into build/webm.lua and runs `lua
build-webm-conf.lua` to write build/webm.conf. Neither output links
against the compiler's Lua. The installed script still runs inside mpv's
embedded Lua, and this change does not touch it.

Switch the compiler host from the default luaPackages (Lua 5.2) to
lua55Packages as part of the move to Lua 5.5. The generated webm.lua and
webm.conf are byte-identical to the Lua 5.2 build, and upstream's
integration suite passes the same way against both outputs with mpv
0.41.0.

Upstream sources:
- https://github.com/ekisu/mpv-webm/blob/395a5835909df26b556b4e929498d93f95638270/Makefile
- https://github.com/ekisu/mpv-webm/blob/395a5835909df26b556b4e929498d93f95638270/build-webm-conf.lua
- https://github.com/leafo/moonscript/tree/26d68f20f4a7f0091ca7f62de9f09b939d8a0787

Assisted-by: Claude (Opus 5.5)
Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/mp/mpv/scripts/mpv-webm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix b/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
index adb8dc5593a7..80565492125b 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
@@ -2,7 +2,7 @@
   lib,
   buildLua,
   fetchFromGitHub,
-  luaPackages,
+  lua55Packages,
   unstableGitUpdater,
 }:
 
@@ -22,7 +22,7 @@ buildLua {
   };
 
   dontBuild = false;
-  nativeBuildInputs = [ luaPackages.moonscript ];
+  nativeBuildInputs = [ lua55Packages.moonscript ];
   scriptPath = "build/webm.lua";
 
   meta = {
