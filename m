From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.lxqt: expose kscreen dbus and systemd services for screen management
Date: Tue, 22 Jul 2025 23:46:50 +0000
Message-ID: <427599.patch.b707d5582ec5@nixpkgs.nixlore.dev>
In-Reply-To: <427599@nixpkgs.nixlore.dev>
References: <427599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427599/commits/b707d5582ec5f4325440918bdea2f299703cc40c
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/lxqt.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/lxqt.nix b/nixos/modules/services/x11/desktop-managers/lxqt.nix
index 7651275c3ee2..76280317c158 100644
--- a/nixos/modules/services/x11/desktop-managers/lxqt.nix
+++ b/nixos/modules/services/x11/desktop-managers/lxqt.nix
@@ -66,6 +66,10 @@ in
     # Link some extra directories in /run/current-system/software/share
     environment.pathsToLink = [ "/share" ];
 
+    # Expose kscreen's D-Bus and systemd services (needed by system-config-monitor)
+    services.dbus.packages = [ pkgs.kdePackages.libkscreen ];
+    ###systemd.user.packages = [ pkgs.kdePackages.libkscreen ];
+
     programs.gnupg.agent.pinentryPackage = mkDefault pkgs.pinentry-qt;
 
     # virtual file systems support for PCManFM-QT
