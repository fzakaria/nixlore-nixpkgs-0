From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: replace timezone hack with even worse timezone hack
Date: Sat, 17 Oct 2026 08:54:55 +0000
Message-ID: <575187.patch.90a5ab5b86e3@nixpkgs.nixlore.dev>
In-Reply-To: <575187@nixpkgs.nixlore.dev>
References: <575187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575187/commits/90a5ab5b86e37647672fe215a7d82e66df636754
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

volvo pls T____T
---
 pkgs/by-name/st/steam/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index 530a0db2fe39..37c21ea98dab 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -109,14 +109,10 @@ let
           export LIBVA_DRIVERS_PATH=/run/opengl-driver/lib/dri:/run/opengl-driver-32/lib/dri
           export VDPAU_DRIVER_PATH=/run/opengl-driver/lib/vdpau:/run/opengl-driver-32/lib/vdpau
 
-          # Steam gets confused by the symlinks to bind mounts to symlinks /etc/localtime ends up being, so help it out.
-          # See also: https://github.com/flathub/com.valvesoftware.Steam/blob/28481f09f33c12b6ac7421d13af9ed1523c54ec4/steam_wrapper/steam_wrapper.py#L160
-          if [ -z ''${TZ+x} ]; then
-            new_TZ="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')"
-            if [ $? -eq 0 ]; then
-              export TZ="$new_TZ"
-            fi
-          fi
+          # Redirect /etc/localtime to our faked location in /usr/share to make pressure-vessel happy
+          # See: https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/be8ef5fae5ce14e13c18b255a793a2be8ab03ee5/pressure-vessel/runtime.c#L4183-4245
+          tz="$(readlink -f /etc/localtime | grep -P -o '(?<=/zoneinfo/).*$')"
+          ln -sf /usr/share/zoneinfo/$tz /etc/localtime
 
           set -a
           ${lib.toShellVars extraEnv}
@@ -135,6 +131,10 @@ let
         '';
 
         extraBwrapArgs = [
+          # pressure-vessel expects to find the timezone info under /usr,
+          # and falls back to weird behaviors otherwise
+          "--bind /etc/zoneinfo /usr/share/zoneinfo"
+
           # Steam will dump crash reports here, make those more accessible
           "--bind-try /tmp/dumps /tmp/dumps"
         ]
