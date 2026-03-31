From: "Nicolas Dumazet" <nicdumz.commits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: fix unit: RequiresMountsFor for stateful directories
Date: Tue, 31 Mar 2026 20:25:18 +0000
Message-ID: <505449.patch.6d727e7a88d7@nixpkgs.nixlore.dev>
In-Reply-To: <505449@nixpkgs.nixlore.dev>
References: <505449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505449/commits/6d727e7a88d7edca81c7755d91c711c4255f6ae9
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
 nixos/modules/services/misc/jellyfin.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 5c08fc478e45..d9e76154f0a8 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -480,6 +480,11 @@ in
           ];
           SystemCallErrorNumber = "EPERM";
         };
+        unitConfig.RequiresMountsFor = [
+          cfg.configDir
+          cfg.logDir
+          cfg.cacheDir
+        ];
       };
     };
 
