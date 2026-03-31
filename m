From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qgis: fix build on darwin
Date: Tue, 31 Mar 2026 10:08:08 +0000
Message-ID: <505253.patch.c967ba0d5d1d@nixpkgs.nixlore.dev>
In-Reply-To: <505253@nixpkgs.nixlore.dev>
References: <505253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505253/commits/c967ba0d5d1d117af2d8321ce451bf8a09af0cf6
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Authored by: Will Cohen <willcohen@users.noreply.github.com>
---
 pkgs/applications/gis/qgis/unwrapped.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 0fa017d2ac7a..daeb5ef8bd97 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -241,7 +241,7 @@ stdenv.mkDerivation rec {
               file "$f" | grep -q "Mach-O" || return 0  # spellok
 
               # QGIS core libraries
-              local qgis_libs=(core gui analysis 3d native app python)
+              local qgis_libs=(core gui analysis 3d native app)
               for lib in "''${qgis_libs[@]}"; do
                 install_name_tool \
                   -change "$out/lib/libqgis_$lib.${version}.dylib" \
@@ -249,6 +249,12 @@ stdenv.mkDerivation rec {
                   "$f" 2>/dev/null || true
               done
 
+              # libqgispython (no underscore, unlike the other qgis libs)
+              install_name_tool \
+                -change "$out/lib/libqgispython.${version}.dylib" \
+                        "$FRAMEWORKS/libqgispython.${version}.dylib" \
+                "$f" 2>/dev/null || true
+
               # QGIS frameworks
               local qgis_frameworks=(core gui analysis 3d native)
               for fw in "''${qgis_frameworks[@]}"; do
