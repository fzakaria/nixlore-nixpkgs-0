From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] steam: restore buildRuntimeEnv on Darwin
Date: Sat, 14 Mar 2026 20:40:26 +0000
Message-ID: <499915.patch.4e88fc1904d3@nixpkgs.nixlore.dev>
In-Reply-To: <499915@nixpkgs.nixlore.dev>
References: <499915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499915/commits/4e88fc1904d38905e85b83ffe3f41bd6624017cd
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep steam.buildRuntimeEnv available on Darwin so Linux-only wrappers like heroic continue to evaluate during cross-platform CI, while steam-run still throws on Darwin.
---
 pkgs/by-name/st/steam/darwin.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/st/steam/darwin.nix b/pkgs/by-name/st/steam/darwin.nix
index 677c055b1a7f..515e56de32fa 100644
--- a/pkgs/by-name/st/steam/darwin.nix
+++ b/pkgs/by-name/st/steam/darwin.nix
@@ -1,9 +1,13 @@
 {
+  callPackage,
   steam-unwrapped,
   stdenvNoCC,
   ...
 }:
 
+let
+  linuxSteam = callPackage ./linux.nix { inherit steam-unwrapped; };
+in
 stdenvNoCC.mkDerivation {
   pname = "steam";
   inherit (steam-unwrapped) version meta;
@@ -23,6 +27,8 @@ stdenvNoCC.mkDerivation {
   '';
 
   passthru = {
+    inherit (linuxSteam) buildRuntimeEnv;
+
     run = throw "steam-run is only available for Linux; the Darwin steam package installs Valve's bootstrap app bundle.";
     run-free = throw "steam-run-free is only available for Linux; the Darwin steam package installs Valve's bootstrap app bundle.";
   };
