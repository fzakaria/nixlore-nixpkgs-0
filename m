From: "x7c2d" <me@x7c2d.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/modemmanager: fix slow ModemManager shutdown
Date: Sun, 26 Apr 2026 23:09:24 +0000
Message-ID: <513813.patch.57db0a438759@nixpkgs.nixlore.dev>
In-Reply-To: <513813@nixpkgs.nixlore.dev>
References: <513813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513813/commits/57db0a438759f8fda6e62840e26d2f9c62d0e5b4
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the ModemManager service (or child processes) do not exit cleanly it
hangs until systemd takes over after `TimoutStopSec` (default 90 secs),
delaying shutdown and/or service restart (see this [issue][0]).

Changing the `KillMode=mixed` fixes this.

[0]: https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/work_items/173>
[1]: https://www.freedesktop.org/software/systemd/man/latest/systemd.kill.html
---
 nixos/modules/services/networking/modemmanager.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/modemmanager.nix b/nixos/modules/services/networking/modemmanager.nix
index 5c7bd325b661..fbaec990b837 100644
--- a/nixos/modules/services/networking/modemmanager.nix
+++ b/nixos/modules/services/networking/modemmanager.nix
@@ -72,6 +72,8 @@ in
         pkgs.libmbim
       ];
 
+      serviceConfig.KillMode = "mixed";
+
       # systemd-networkd doesn't start ModemManager when required
       wantedBy = lib.mkIf useNetworkd [ "network-online.target" ];
     };
