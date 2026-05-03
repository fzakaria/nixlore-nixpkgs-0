From: "x7c2d" <me@x7c2d.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/modemmanager: fix slow ModemManager shutdown
Date: Sun, 03 May 2026 10:18:45 +0000
Message-ID: <516073.patch.cabcc3873e5a@nixpkgs.nixlore.dev>
In-Reply-To: <516073@nixpkgs.nixlore.dev>
References: <516073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516073/commits/cabcc3873e5ac62ad64a0c82dff1630d9143440c
X-GitHub-Login: x7c2d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the ModemManager service (or child processes) do not exit cleanly it
hangs until systemd takes over after `TimoutStopSec` (default 90 secs),
delaying shutdown and/or service restart (see [0]).

Changing the `KillMode=mixed`[1] fixes this.

[0]: https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/work_items/173
[1]: https://www.freedesktop.org/software/systemd/man/latest/systemd.kill.html
---
 nixos/modules/services/networking/modemmanager.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/modemmanager.nix b/nixos/modules/services/networking/modemmanager.nix
index e5213c988926..599c57da9b3f 100644
--- a/nixos/modules/services/networking/modemmanager.nix
+++ b/nixos/modules/services/networking/modemmanager.nix
@@ -73,6 +73,7 @@ in
       ];
 
       wantedBy = [ "network.target" ];
+      serviceConfig.KillMode = "mixed";
     };
 
     /*
