From: "Onni Hakala" <onni@flaky.build>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/hadoop: add util-linux to yarn-nodemanager path
Date: Mon, 28 Sep 2026 20:26:38 +0000
Message-ID: <568006.patch.f0506b2baa1a@nixpkgs.nixlore.dev>
In-Reply-To: <568006@nixpkgs.nixlore.dev>
References: <568006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568006/commits/f0506b2baa1acb88caa38c26e1f55dd94e1bad37
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

preStart runs `umount`, which isn't on the service's default PATH, so
`|| true` hid a command-not-found and the cgroup was never unmounted.

Claude-Session: https://claude.ai/code/session_01NFjjzzesiZ517TYSeSM533
Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/cluster/hadoop/yarn.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/cluster/hadoop/yarn.nix b/nixos/modules/services/cluster/hadoop/yarn.nix
index e46799e3870d..3d23bdbf8b18 100644
--- a/nixos/modules/services/cluster/hadoop/yarn.nix
+++ b/nixos/modules/services/cluster/hadoop/yarn.nix
@@ -157,6 +157,7 @@ in
         wantedBy = [ "multi-user.target" ];
         inherit (cfg.yarn.nodemanager) restartIfChanged;
         environment = cfg.yarn.nodemanager.extraEnv;
+        path = [ pkgs.util-linux ]; # umount
 
         preStart = ''
           # create log dir
