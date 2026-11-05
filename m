From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oxidezap: fix tray icons without a desktop icon theme
Date: Thu, 05 Nov 2026 11:52:54 +0000
Message-ID: <583588.patch.58b064796bb5@nixpkgs.nixlore.dev>
In-Reply-To: <583588@nixpkgs.nixlore.dev>
References: <583588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583588/commits/58b064796bb5d511a944633d1f85d623fa26f13c
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use explicit Adwaita Legacy icon paths for disconnected, connected and
unread states so StatusNotifier hosts can display them without relying
on the desktop icon theme.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ox/oxidezap/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ox/oxidezap/package.nix b/pkgs/by-name/ox/oxidezap/package.nix
index 8ebed6bfe9ea..567abca6d226 100644
--- a/pkgs/by-name/ox/oxidezap/package.nix
+++ b/pkgs/by-name/ox/oxidezap/package.nix
@@ -11,6 +11,7 @@
   makeDesktopItem,
   copyDesktopItems,
   alsa-lib,
+  adwaita-icon-theme-legacy,
   fontconfig,
   makeFontsConf,
   dejavu_fonts,
@@ -71,6 +72,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace crates/daemon/src/window/native.rs \
       --replace-fail '#!/bin/sh' '#!${runtimeShell}'
 
+    # Tray hosts may not resolve these names in their own icon theme.
+    substituteInPlace crates/daemon/src/tray/linux.rs \
+      --replace-fail '"user-offline"' '"${adwaita-icon-theme-legacy}/share/icons/AdwaitaLegacy/32x32/legacy/user-offline.png"' \
+      --replace-fail '"user-available"' '"${adwaita-icon-theme-legacy}/share/icons/AdwaitaLegacy/32x32/legacy/user-available.png"' \
+      --replace-fail '"mail-unread"' '"${adwaita-icon-theme-legacy}/share/icons/AdwaitaLegacy/32x32/legacy/mail-unread.png"'
+
     # Link against the maintained system Opus instead of the bundled copy.
     substituteInPlace $cargoDepsCopy/*/opusic-sys-*/Cargo.toml \
       --replace-fail 'default = ["bundled"]' 'default = []'
