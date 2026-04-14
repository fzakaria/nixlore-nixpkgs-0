From: "Leu" <61083894+leuflatworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kdePackages.plasma-mobile: fix keyboard on NixOS
Date: Tue, 14 Apr 2026 17:12:09 +0000
Message-ID: <510025.patch.72914147d3b4@nixpkgs.nixlore.dev>
In-Reply-To: <510025@nixpkgs.nixlore.dev>
References: <510025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510025/commits/72914147d3b409e2b387cf278123315ad798a341
X-GitHub-Login: leuflatworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plasma-mobile-envmanager writes `/usr/share/applications/org.kde.plasma.keyboard.desktop`
to ~/.config/plasma-mobile/kwinrc as the default InputMethod. This FHS
path does not exist on NixOS, so KWin cannot load the virtual keyboard
plugin and the on-screen keyboard never appears on first boot.

The entry is written with the KConfig immutable ($i) marker, which
prevents overriding it via /etc/xdg/kwinrc. Rewriting the path prefix
in envmanager/config.h at build time is the only working fix.

Tested on Panasonic TOUGHBOOK FZ-G2 with nixos-unstable; on-screen
keyboard now appears automatically in text fields on clean first boot.
---
 pkgs/kde/plasma/plasma-mobile/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/kde/plasma/plasma-mobile/default.nix b/pkgs/kde/plasma/plasma-mobile/default.nix
index f0af2072c00a..d196dff8fca0 100644
--- a/pkgs/kde/plasma/plasma-mobile/default.nix
+++ b/pkgs/kde/plasma/plasma-mobile/default.nix
@@ -17,6 +17,17 @@ mkKdeDerivation {
   # FIXME: work around Qt 6.10 cmake API changes
   cmakeFlags = [ "-DQT_FIND_PRIVATE_MODULES=1" ];
 
+  # Upstream hardcodes an FHS path in envmanager/config.h for the default
+  # kwinrc InputMethod. plasma-mobile-envmanager writes this to
+  # ~/.config/plasma-mobile/kwinrc as an immutable ([$i]) entry, so it cannot
+  # be overridden by /etc/xdg. Rewrite the prefix to the NixOS system path so
+  # the on-screen keyboard loads on first boot.
+  postPatch = ''
+    substituteInPlace envmanager/config.h \
+      --replace-fail "/usr/share/applications/org.kde.plasma.keyboard.desktop" \
+      "/run/current-system/sw/share/applications/org.kde.plasma.keyboard.desktop"
+  '';
+
   postFixup = ''
     substituteInPlace "$out/share/wayland-sessions/plasma-mobile.desktop" \
       --replace-fail \
