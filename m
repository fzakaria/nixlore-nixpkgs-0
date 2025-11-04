From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/52] nixos/gnome: Replace evince with papers
Date: Tue, 04 Nov 2025 02:56:42 +0000
Message-ID: <458325.patch.404b8ce70d2a@nixpkgs.nixlore.dev>
In-Reply-To: <458325@nixpkgs.nixlore.dev>
References: <458325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458325/commits/404b8ce70d2a695625e1fa79ccf14ecb40851f91
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-build-meta/-/commit/a392cd2c8b3d027e0595da24f655085c9b61bc17
https://gitlab.gnome.org/GNOME/gnome-build-meta/-/commit/920445bde786b2793840db748b3d6086627bf3d1
---
 nixos/doc/manual/release-notes/rl-2511.section.md | 1 +
 nixos/modules/services/desktop-managers/gnome.nix | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 8b228d409752..98d4f5085e5b 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -27,6 +27,7 @@
   - Removes X11 session support. Though you can still run X11 apps using XWayland.
   - gnome-session’s custom service manager was removed in favour of using systemd.
   - GDM now allows multiple seats, which is useful for e.g. remote logins. Though we currently [limit this to five greeter instances](https://github.com/NixOS/nixpkgs/issues/458058).
+  - `papers` document viewer is now installed by default, replacing `evince`. Though we still include `evince` transitively by `sushi` (quick previewer used by Files/Nautilus) You can disable either using [](#opt-environment.gnome.excludePackages) and restore `evince` with [](#opt-programs.evince.enable).
 
   Refer to the [GNOME release notes](https://release.gnome.org/49/) for more details.
 
diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index 62b6df1ed4e4..b2966715e737 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -465,6 +465,7 @@ in
         pkgs.gnome-weather
         pkgs.loupe
         pkgs.nautilus
+        pkgs.papers
         pkgs.gnome-connections
         pkgs.simple-scan
         pkgs.snapshot
@@ -476,7 +477,6 @@ in
       # Since some of these have a corresponding package, we only
       # enable that program module if the package hasn't been excluded
       # through `environment.gnome.excludePackages`
-      programs.evince.enable = notExcluded pkgs.evince;
       programs.file-roller.enable = notExcluded pkgs.file-roller;
       programs.geary.enable = notExcluded pkgs.geary;
       programs.gnome-disks.enable = notExcluded pkgs.gnome-disk-utility;
