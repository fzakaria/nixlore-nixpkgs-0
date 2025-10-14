From: "Rhys" <rimmington@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ups: remove Slice from UPS shutdown service
Date: Tue, 14 Oct 2025 18:28:06 +0000
Message-ID: <452019.patch.4bcedb331350@nixpkgs.nixlore.dev>
In-Reply-To: <452019@nixpkgs.nixlore.dev>
References: <452019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452019/commits/4bcedb3313502c7d5e6355b32e8abce1985b85e5
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system-ups.slice conflicts with shutdown.target, so
ups-killpower.service is never queued at shutdown.
The slice isn't doing anything; removing it is a simple fix.

(cherry picked from commit 30aa6b71f2392f188687697a00ceb151e55005a7)
---
 nixos/modules/services/monitoring/ups.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 28a573eeccfd..7ca9a63d95af 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -680,7 +680,6 @@ in
       serviceConfig = {
         Type = "oneshot";
         ExecStart = "${cfg.package}/bin/upsdrvctl shutdown";
-        Slice = "system-ups.slice";
       };
     };
 
