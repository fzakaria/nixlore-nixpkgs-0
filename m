From: "tbereknyei" <tbereknyei@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentabletdriver: fix typo for shell var
Date: Tue, 27 Oct 2026 13:26:35 +0000
Message-ID: <579653.patch.268e755e6457@nixpkgs.nixlore.dev>
In-Reply-To: <579653@nixpkgs.nixlore.dev>
References: <579653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579653/commits/268e755e6457d8ea41d0dabe7876f5735a0175c3
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/opentabletdriver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/opentabletdriver.nix b/nixos/modules/hardware/opentabletdriver.nix
index 44e28b31b387..7003e8992ac0 100644
--- a/nixos/modules/hardware/opentabletdriver.nix
+++ b/nixos/modules/hardware/opentabletdriver.nix
@@ -75,7 +75,7 @@ in
         # https://github.com/OpenTabletDriver/OpenTabletDriver/issues/4885
         ExecStartPre = pkgs.writeShellScript "poll-for-non-gdm-greeter-display" ''
           if [[ "$USER" = "gdm-greeter"* \
-              || ( "$${XDG_SESSION_TYPE}" = wayland && -z "$${WAYLAND_DISPLAY}" ) ]]; then
+              || ( "''${XDG_SESSION_TYPE}" = wayland && -z "''${WAYLAND_DISPLAY}" ) ]]; then
             exit 1
           fi
         '';
