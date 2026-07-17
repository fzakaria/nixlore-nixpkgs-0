From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] nixos/tests: let LightDM use nspawn seats
Date: Fri, 17 Jul 2026 22:48:41 +0000
Message-ID: <543078.patch.bf01e5132c7f@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/bf01e5132c7f1aa17165790a4a4f99865f4ae169
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logind reports CanGraphical=no for an nspawn seat because the container
has no display hardware. LightDM consequently stops after "Monitoring
logind for seats" and never starts X.

The dummy X server does not need display hardware, so disable LightDM's
graphical-seat check for nspawn tests.

Assisted-by: Codex gpt-5.6-sol xhigh
---
 nixos/tests/common/x11.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
index 99908a12f25a..b5a8dee683a1 100644
--- a/nixos/tests/common/x11.nix
+++ b/nixos/tests/common/x11.nix
@@ -25,6 +25,12 @@ in
           y = 768;
         }
       ];
+
+      # logind correctly marks an nspawn seat without display hardware as
+      # non-graphical. The dummy X server does not depend on that hardware.
+      displayManager.lightdm.extraConfig = ''
+        logind-check-graphical = false
+      '';
     })
   ];
 
