From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/pcscd: add 'pcscd' user and group
Date: Mon, 05 Jan 2026 12:34:51 +0000
Message-ID: <477133.patch.045a0c2af3bc@nixpkgs.nixlore.dev>
In-Reply-To: <477133@nixpkgs.nixlore.dev>
References: <477133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477133/commits/045a0c2af3bcd905eaaee4dab2e8338994c7d7b6
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In preparation for pcsclite (>=2.4.0) upgrade, where this user and group
is required.
---
 nixos/modules/services/hardware/pcscd.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index 10229c468740..88d6a7296ac6 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -134,5 +134,12 @@ in
         "${lib.getExe package} -f -x -c ${cfgFile} ${lib.escapeShellArgs cfg.extraArgs}"
       ];
     };
+
+    users.users.pcscd = {
+      isSystemUser = true;
+      group = "pcscd";
+    };
+
+    users.groups.pcscd = { };
   };
 }
