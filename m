From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/cpupower-gui: pass --apply to the config command
Date: Fri, 21 Aug 2026 11:55:25 +0000
Message-ID: <555034.patch.debac255b62b@nixpkgs.nixlore.dev>
In-Reply-To: <555034@nixpkgs.nixlore.dev>
References: <555034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555034/commits/debac255b62b1bcb14a78a206491a46d7fc8a604
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream turned `apply` from a positional into a flag to fix Python 3.14
compatibility, so a bare `config` no longer applies anything -- it falls
through and starts the GUI, which never exits under Type=oneshot.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 nixos/modules/services/desktops/cpupower-gui.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktops/cpupower-gui.nix b/nixos/modules/services/desktops/cpupower-gui.nix
index 0a4cbf2a11d5..177b16064400 100644
--- a/nixos/modules/services/desktops/cpupower-gui.nix
+++ b/nixos/modules/services/desktops/cpupower-gui.nix
@@ -24,7 +24,7 @@ in
         wantedBy = [ "graphical-session.target" ];
         serviceConfig = {
           Type = "oneshot";
-          ExecStart = "${lib.getExe cfg.package} config";
+          ExecStart = "${lib.getExe cfg.package} config --apply";
         };
       };
     };
@@ -34,7 +34,7 @@ in
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           Type = "oneshot";
-          ExecStart = "${lib.getExe cfg.package} config";
+          ExecStart = "${lib.getExe cfg.package} config --apply";
         };
       };
       cpupower-gui-helper = {
