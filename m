From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic: set Electron window class
Date: Sun, 24 May 2026 04:32:56 +0000
Message-ID: <523536.patch.9759297bf2fa@nixpkgs.nixlore.dev>
In-Reply-To: <523536@nixpkgs.nixlore.dev>
References: <523536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523536/commits/9759297bf2fa92b178c5ff622a3685ce0324f99a
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heroic-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index fe5df97a6ba3..e94ad32c3e41 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -108,6 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
       "${epic-integration}/EpicGamesLauncher.exe" \
       "$bin_dir/x64/win32/"
 
+    # Match StartupWMClass in the desktop file so taskbars can associate the
+    # running Electron window with Heroic's icon.
     makeWrapper "${lib.getExe electron}" "$out/bin/heroic" \
       --inherit-argv0 \
       --set ELECTRON_FORCE_IS_PACKAGED 1 \
@@ -118,6 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
           ]
         )
       }" \
+      --add-flags --class=heroic \
       --add-flags --disable-gpu-compositing \
       --add-flags $out/opt/heroic/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
