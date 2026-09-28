From: "MeiNic" <nico.meissner2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: fix taskbar/launcher badge count on Linux
Date: Mon, 28 Sep 2026 13:56:56 +0000
Message-ID: <567882.patch.46b3127bf566@nixpkgs.nixlore.dev>
In-Reply-To: <567882@nixpkgs.nixlore.dev>
References: <567882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567882/commits/46b3127bf56677efb6d1ca7cf3d14a9b1ac09be6
X-GitHub-Login: MeiNic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Electron implements Linux launcher badges by dlopen()-ing libunity at
runtime to emit a com.canonical.Unity.LauncherEntry D-Bus signal, but
signal-desktop doesn't put libunity on LD_LIBRARY_PATH, so the dlopen
silently fails and no signal is ever emitted.

This dependency won't show up in `ldd` since it's loaded dynamically
rather than linked at build time. The same blind spot previously led
to libunity being removed from Discord's package in #423327 based on
ldd output, which broke its badge and was reverted in #445254 once
that was noticed on KDE.

Tested on KDE Plasma 6: before this change, `dbus-monitor --session
"interface='com.canonical.Unity.LauncherEntry'"` shows no signal at
all, even with unread messages. After it, an Update signal fires with
count/count-visible set and the badge renders.

Note upstream Electron removed this mechanism entirely in Electron 44
(see #529862), so this fix is only effective while signal-desktop
tracks electron_43.

Assisted-by: Claude Sonnet 5 (Anthropic; Claude Code, claude-sonnet-5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/si/signal-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 32dbb5f4ae6a..f1920ce95598 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -12,6 +12,7 @@
   electron_43,
   python3,
   makeWrapper,
+  libunity,
   callPackage,
   fetchFromGitHub,
   fetchurl,
@@ -310,6 +311,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper '${lib.getExe electron}' "$out/bin/signal-desktop" \
       --add-flags "$out/share/signal-desktop/app.asar" \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libunity ]} \
       --add-flags ${lib.escapeShellArg commandLineArgs}
   ''
   + ''
