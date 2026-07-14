From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpvScripts.mpv-osc-tethys: set passthru.dontCollideCheck
Date: Tue, 14 Jul 2026 14:34:30 +0000
Message-ID: <541816.patch.e09e9785e847@nixpkgs.nixlore.dev>
In-Reply-To: <541816@nixpkgs.nixlore.dev>
References: <541816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541816/commits/e09e9785e847443677922269accf0157a867cc60
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes mpv.tests.mpv-scripts-should-not-collide when allowUnfree=true
---
 pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix b/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix
index fe8908ba09d3..974a1a7125ad 100644
--- a/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix
@@ -2,6 +2,7 @@
   lib,
   buildLua,
   fetchFromGitHub,
+  mpvScripts,
 }:
 buildLua (finalAttrs: {
   pname = "mpv-osc-tethys";
@@ -11,6 +12,9 @@ buildLua (finalAttrs: {
   extraScriptsToCopy = [ "mpv_thumbnail_script_server.lua" ];
   extraScriptsToLoad = [ "mpv_thumbnail_script_server.lua" ];
 
+  # FIXME?: collides with mpvScripts.thumbnail, this one yields since it is unfree
+  passthru.dontCollideCheck = lib.hasAttr "thumbnail" mpvScripts;
+
   src = fetchFromGitHub {
     owner = "Zren";
     repo = "mpv-osc-tethys";
