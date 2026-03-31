From: "Nicolas Dumazet" <nicdumz.commits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sddm: fix unit: add RequiresMountsFor for state directory
Date: Tue, 31 Mar 2026 20:06:45 +0000
Message-ID: <505442.patch.d47e4024287a@nixpkgs.nixlore.dev>
In-Reply-To: <505442@nixpkgs.nixlore.dev>
References: <505442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505442/commits/d47e4024287a732ced62e64bcd75f4d2455e5441
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps correctness for systems which need to mount particular
directories (impermanence, preservation). This option has no effect if
the system does not need to mount directories / if no mountpoints exist
for this directory or its parents.

Signed-off-by: Nicolas Dumazet <nicdumz.commits@gmail.com>
---
 nixos/modules/services/display-managers/sddm.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index b960c7e63d8d..ec6397179acc 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -439,6 +439,10 @@ in
           "plymouth-quit.service"
           "systemd-logind.service"
         ];
+        # sddm stores state in this directory, which should be mounted.
+        unitConfig.RequiresMountsFor = [
+          config.users.users.sddm.home
+        ];
       };
     };
   };
