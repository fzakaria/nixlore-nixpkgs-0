From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wio: drop
Date: Mon, 07 Dec 2026 22:15:23 +0000
Message-ID: <598975.patch.4c27a810db56@nixpkgs.nixlore.dev>
In-Reply-To: <598975@nixpkgs.nixlore.dev>
References: <598975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598975/commits/4c27a810db56d14907668e0e08033c42d1b4a34c
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream's last commit added support for wlroots 0.19 in June 2025. It
does not support wlroots 0.20, and the package has no maintainers.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/wi/wio/package.nix | 85 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 85 deletions(-)
 delete mode 100644 pkgs/by-name/wi/wio/package.nix

diff --git a/pkgs/by-name/wi/wio/package.nix b/pkgs/by-name/wi/wio/package.nix
deleted file mode 100644
index 5177fc94b50e..000000000000
--- a/pkgs/by-name/wi/wio/package.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  alacritty,
-  cage,
-  cairo,
-  libxkbcommon,
-  makeWrapper,
-  libgbm,
-  meson,
-  ninja,
-  pkg-config,
-  wayland-scanner,
-  udev,
-  unstableGitUpdater,
-  wayland,
-  wayland-protocols,
-  wlroots_0_19,
-  xwayland,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wio";
-  version = "0.19.0";
-
-  src = fetchFromGitLab {
-    owner = "Rubo";
-    repo = "wio";
-    rev = finalAttrs.version;
-    hash = "sha256-Ol9/dMYg1L+3jGFMpKsAPUAA7hkxu/v88JrI3v+ozAM=";
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    meson
-    ninja
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    cairo
-    libxkbcommon
-    libgbm
-    udev
-    wayland
-    wayland-protocols
-    wlroots_0_19
-    xwayland
-  ];
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=maybe-uninitialized";
-
-  postInstall = ''
-    wrapProgram $out/bin/wio \
-      --prefix PATH ":" "${
-        lib.makeBinPath [
-          alacritty
-          cage
-        ]
-      }"
-  '';
-
-  passthru = {
-    providedSessions = [ "wio" ];
-    updateScript = unstableGitUpdater { };
-  };
-
-  meta = {
-    homepage = "https://github.com/Rubo3/wio";
-    description = "Wayland compositor similar to Plan 9's rio";
-    longDescription = ''
-      Wio is a Wayland compositor for Linux and FreeBSD which has a similar look
-      and feel to plan9's rio.
-    '';
-    license = lib.licenses.bsd3;
-    mainProgram = "wio";
-    maintainers = [ ];
-    inherit (wayland.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1f307abfa871..136e16df2b51 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3019,6 +3019,7 @@ mapAliases {
       (winePackagesFor "wineWow");
   wingpanel-indicator-ayatana = throw "'wingpanel-indicator-ayatana' has been removed as it is archived upstream and doesn't work with pantheon 8 and onwards. Use wingpanel-indicator-namarupa instead"; # Added 2026-01-14
   winhelpcgi = throw "'winhelpcgi' has been removed as it was unmaintained upstream and broken with GCC 14"; # Added 2025-06-14
+  wio = throw "'wio' has been removed as it is unmaintained and does not support wlroots 0.20"; # Added 2026-12-07
   wireshark-qt = warnAlias "'wireshark-qt' has been renamed to/replaced by 'wireshark'" wireshark; # Added 2026-01-23
   wkhtmltopdf-bin = throw "'wkhtmltopdf-bin' has been renamed to/replaced by 'wkhtmltopdf'"; # Converted to throw 2025-10-27
   wl-vapi-gen = throw "'wl-vapi-gen' has been removed because its main and only consumer (astal) has been also removed"; # Added 2026-10-03
