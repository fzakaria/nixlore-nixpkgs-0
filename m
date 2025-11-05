From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/83] nixos/gnome: Replace totem with showtime
Date: Wed, 05 Nov 2025 13:12:39 +0000
Message-ID: <458816.patch.c787acb9c928@nixpkgs.nixlore.dev>
In-Reply-To: <458816@nixpkgs.nixlore.dev>
References: <458816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458816/commits/c787acb9c928ec3483159573e88c94b94e677fe9
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-build-meta/-/commit/1889a6c96b4ae777f2321f9909e3f666b4811f9b
https://gitlab.gnome.org/GNOME/gnome-build-meta/-/commit/ee7940d7b4842d9eee20c2a0d383e8eb08a859c0
---
 nixos/doc/manual/release-notes/rl-2511.section.md | 1 +
 nixos/modules/services/desktop-managers/gnome.nix | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index c7a9853686c3..b5627967d806 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -28,6 +28,7 @@
   - gnome-session’s custom service manager was removed in favour of using systemd.
   - GDM now allows multiple seats, which is useful for e.g. remote logins. Though we currently [limit this to five greeter instances](https://github.com/NixOS/nixpkgs/issues/458058).
   - `papers` document viewer is now installed by default, replacing `evince`. Though we still include `evince` transitively by `sushi` (quick previewer used by Files/Nautilus) You can disable either using [](#opt-environment.gnome.excludePackages) and restore `evince` with [](#opt-programs.evince.enable).
+  - `showtime` video player is now installed by default, replacing `totem`. You can disable it using [](#opt-environment.gnome.excludePackages) and restore `totem` with [](#opt-environment.systemPackages).
 
   Refer to the [GNOME release notes](https://release.gnome.org/49/) for more details.
 
diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index b2966715e737..faa5085cc9e7 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -232,7 +232,7 @@ in
 
     environment.gnome.excludePackages = mkOption {
       default = [ ];
-      example = literalExpression "[ pkgs.totem ]";
+      example = literalExpression "[ pkgs.showtime ]";
       type = types.listOf types.package;
       description = "Which packages gnome should exclude from the default environment";
     };
@@ -467,9 +467,9 @@ in
         pkgs.nautilus
         pkgs.papers
         pkgs.gnome-connections
+        pkgs.showtime
         pkgs.simple-scan
         pkgs.snapshot
-        pkgs.totem
         pkgs.yelp
       ] config.environment.gnome.excludePackages;
 
