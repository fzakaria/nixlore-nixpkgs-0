From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freedoom: look up wads in nix store
Date: Thu, 04 Jun 2026 14:01:39 +0000
Message-ID: <527981.patch.cd0853c3d140@nixpkgs.nixlore.dev>
In-Reply-To: <527981@nixpkgs.nixlore.dev>
References: <527981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527981/commits/cd0853c3d140472cb2340e57f0004fb00d2ba971
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default freedoom script looks in FHS locations which is not useful
when running the nixpkgs version.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/fr/freedoom/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fr/freedoom/package.nix b/pkgs/by-name/fr/freedoom/package.nix
index 4d9753f1bf38..4de73f7bf289 100644
--- a/pkgs/by-name/fr/freedoom/package.nix
+++ b/pkgs/by-name/fr/freedoom/package.nix
@@ -20,6 +20,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-uOLyh/epVxv3/N+6P1glBX1ZkGWzHWGaERYZRSL/3AU=";
   };
 
+  postPatch = ''
+    substituteInPlace dist/freedoom \
+      --replace-fail 'DOOMWADPATH="$(echo "''${PATHS[@]}" | tr '"' '"' :)"' \
+                     "DOOMWADPATH=$out/share/games/doom"
+  '';
+
   strictDeps = true;
 
   nativeBuildInputs = [
