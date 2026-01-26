From: "Samuel Dionne-Riel" <samuel.dionne-riel@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_nixos/modules:_Fix_=E2=80=9Cdanklinux=E2=80=9D_team?= =?utf-8?q?_members_reference?=
Date: Mon, 26 Jan 2026 21:22:23 +0000
Message-ID: <484155.patch.5bb6317349ab@nixpkgs.nixlore.dev>
In-Reply-To: <484155@nixpkgs.nixlore.dev>
References: <484155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484155/commits/5bb6317349abfe7569cc5a3831e63a5f6c054787
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These evaluation errors were introduced in #470576:

 - e60e3f9ded96318fdf6a1c079541b1013536e7f4
 - 0de2873a44048f045695efb58ec198c74f7d1bf6
---
 nixos/modules/programs/dsearch.nix                      | 2 +-
 nixos/modules/programs/wayland/dms-shell.nix            | 2 +-
 nixos/modules/services/display-managers/dms-greeter.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/dsearch.nix b/nixos/modules/programs/dsearch.nix
index a719631312be..f1597189fa38 100644
--- a/nixos/modules/programs/dsearch.nix
+++ b/nixos/modules/programs/dsearch.nix
@@ -49,5 +49,5 @@ in
     systemd.user.services.dsearch.wantedBy = mkIf cfg.systemd.enable [ cfg.systemd.target ];
   };
 
-  meta.maintainers = lib.teams.danklinux.maintainers;
+  meta.maintainers = lib.teams.danklinux.members;
 }
diff --git a/nixos/modules/programs/wayland/dms-shell.nix b/nixos/modules/programs/wayland/dms-shell.nix
index 233590bcf3ec..53f84c1a41b1 100644
--- a/nixos/modules/programs/wayland/dms-shell.nix
+++ b/nixos/modules/programs/wayland/dms-shell.nix
@@ -226,5 +226,5 @@ in
     hardware.graphics.enable = lib.mkDefault true;
   };
 
-  meta.maintainers = lib.teams.danklinux.maintainers;
+  meta.maintainers = lib.teams.danklinux.members;
 }
diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
index 246a02ea414f..94b79bd19a5f 100644
--- a/nixos/modules/services/display-managers/dms-greeter.nix
+++ b/nixos/modules/services/display-managers/dms-greeter.nix
@@ -294,5 +294,5 @@ in
     services.libinput.enable = mkDefault true;
   };
 
-  meta.maintainers = lib.teams.danklinux.maintainers;
+  meta.maintainers = lib.teams.danklinux.members;
 }
