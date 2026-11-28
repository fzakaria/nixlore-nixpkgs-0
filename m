From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scarab: fix launch without GNOME schemas
Date: Sat, 28 Nov 2026 18:15:21 +0000
Message-ID: <594666.patch.bb49c9e06e32@nixpkgs.nixlore.dev>
In-Reply-To: <594666@nixpkgs.nixlore.dev>
References: <594666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594666/commits/bb49c9e06e32ff89bb9e7dda53e47b8a280f4c2c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scarab/scaling-settings.bash | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scarab/scaling-settings.bash b/pkgs/by-name/sc/scarab/scaling-settings.bash
index f4bfdfd6389f..812663d7285e 100644
--- a/pkgs/by-name/sc/scarab/scaling-settings.bash
+++ b/pkgs/by-name/sc/scarab/scaling-settings.bash
@@ -1,7 +1,7 @@
 # Keep existing value if it is already non-empty
 if [[ -z "${AVALONIA_GLOBAL_SCALE_FACTOR-}" ]] && command -v gsettings >/dev/null; then
     echo 'Attempting to get GNOME desktop interface scaling factor' >&2
-    AVALONIA_GLOBAL_SCALE_FACTOR="$(gsettings get org.gnome.desktop.interface scaling-factor)"
+    AVALONIA_GLOBAL_SCALE_FACTOR="$(gsettings get org.gnome.desktop.interface scaling-factor || true)"
     AVALONIA_GLOBAL_SCALE_FACTOR="${AVALONIA_GLOBAL_SCALE_FACTOR##* }"
 fi
 
@@ -12,7 +12,7 @@ fi
 
 if [[ -z "${AVALONIA_GLOBAL_SCALE_FACTOR-}" ]] && command -v xrdb >/dev/null; then
     echo 'Attempting to get scaling factor from X FreeType DPI setting' >&2
-    dpi="$(xrdb -get Xft.dpi)"
+    dpi="$(xrdb -get Xft.dpi || true)"
     if [[ -n "${dpi}" ]]; then
         AVALONIA_GLOBAL_SCALE_FACTOR=$(echo "scale=2; ${dpi}/96" | bc)
     fi
