From: "Alice Jacka" <jacka.alice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/recyclarr: Add restartTriggers to timer configuration
Date: Fri, 30 Jan 2026 06:04:21 +0000
Message-ID: <485240.patch.c544f81da34d@nixpkgs.nixlore.dev>
In-Reply-To: <485240@nixpkgs.nixlore.dev>
References: <485240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485240/commits/c544f81da34db5dfc3bc6c65f90c7b5f681b22c8
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this, config changes would not be applied until the timer triggers again (up to 5m by default)
---
 nixos/modules/services/misc/recyclarr.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
index 4570e5fc9f3a..c4a48a4a235a 100644
--- a/nixos/modules/services/misc/recyclarr.nix
+++ b/nixos/modules/services/misc/recyclarr.nix
@@ -144,6 +144,8 @@ in
       wantedBy = [ "timers.target" ];
       partOf = [ "recyclarr.service" ];
 
+      restartTriggers = [ configPath ];
+
       timerConfig = {
         OnCalendar = cfg.schedule;
         Persistent = true;
