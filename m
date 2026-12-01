From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cider-2: fix StartupWMClass and Wayland wrapper flags
Date: Tue, 01 Dec 2026 06:05:59 +0000
Message-ID: <595957.patch.80566cd348e8@nixpkgs.nixlore.dev>
In-Reply-To: <595957@nixpkgs.nixlore.dev>
References: <595957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595957/commits/80566cd348e82323797af00779717d57dd0bb69c
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Change StartupWMClass from Cider to cider in cider-2.desktop so Wayland/GNOME docks match the running window (wmclass is cider) to the desktop entry and icon.
- Fix Nix multiline string escaping in makeWrapper --add-flags for NIXOS_OZONE_WL/WAYLAND_DISPLAY, which previously passed literal backslash-escaped syntax and trailing }} to the Cider binary.
---
 pkgs/by-name/ci/cider-2/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
index 12fffb049c47..939bf2d6ea1e 100644
--- a/pkgs/by-name/ci/cider-2/package.nix
+++ b/pkgs/by-name/ci/cider-2/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     # The prefixes that follow --add-flags are typically injected via wrapGAppsHook3.
     # We append them manually instead to avoid a double-wrapping.
     makeWrapper $out/lib/cider/Cider $out/bin/cider-2 \
-      --add-flags "\$\{NIXOS_OZONE_WL:+\$\{WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true\}\}" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --add-flags "--no-sandbox --disable-gpu-sandbox" \
       --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
       --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
@@ -85,7 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/share/applications/cider.desktop $out/share/applications/cider-2.desktop
     substituteInPlace $out/share/applications/cider-2.desktop \
       --replace-fail Exec=cider Exec=cider-2 \
-      --replace-fail Icon=cider Icon=cider-2
+      --replace-fail Icon=cider Icon=cider-2 \
+      --replace-fail StartupWMClass=Cider StartupWMClass=cider
 
     install -Dm444 $out/share/pixmaps/cider.png \
       $out/share/icons/hicolor/256x256/apps/cider-2.png
