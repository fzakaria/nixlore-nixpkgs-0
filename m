From: "Mae PUGIN" <48982737+mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/displaylink: kill dlm promptly instead of waiting out the stop timeout
Date: Sun, 16 Aug 2026 13:04:24 +0000
Message-ID: <553315.patch.75470a3dba99@nixpkgs.nixlore.dev>
In-Reply-To: <553315@nixpkgs.nixlore.dev>
References: <553315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553315/commits/75470a3dba99a7f8e4464461b1516a039588b03e
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 nixos/modules/hardware/video/displaylink.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
index bee931da1806..ec9097b60f2b 100644
--- a/nixos/modules/hardware/video/displaylink.nix
+++ b/nixos/modules/hardware/video/displaylink.nix
@@ -73,6 +73,9 @@ in
         Restart = "always";
         RestartSec = 5;
         LogsDirectory = "displaylink";
+        # DisplayLinkManager ignores SIGTERM and has no state to flush, so
+        # systemd waits out the default 90s stop timeout before SIGKILLing it.
+        TimeoutStopSec = 5;
       };
     };
 
