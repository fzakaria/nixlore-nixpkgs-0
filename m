From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/zammad: use systemd notify and watchdog features
Date: Thu, 26 Nov 2026 15:20:51 +0000
Message-ID: <593683.patch.57a0ed31bc70@nixpkgs.nixlore.dev>
In-Reply-To: <593683@nixpkgs.nixlore.dev>
References: <593683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593683/commits/57a0ed31bc7076cec80192731af6df5be5d2dc3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25c2188438e2f33fe944c6bdde841754d59f6fc9)
---
 nixos/modules/services/development/zammad.nix | 3 +++
 nixos/tests/zammad.nix                        | 2 --
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index 393626fad0ba..256850056eb7 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -340,6 +340,9 @@ in
         # loading all the gems takes time
         TimeoutStartSec = 1200;
         ExecStart = "${package}/script/rails server -b ${cfg.host} -p ${toString cfg.port}";
+        Type = "notify";
+        NotifyAccess = "all";
+        WatchdogSec = 10;
       };
       after = [
         "network.target"
diff --git a/nixos/tests/zammad.nix b/nixos/tests/zammad.nix
index 03778784cbfc..340aaa3f1097 100644
--- a/nixos/tests/zammad.nix
+++ b/nixos/tests/zammad.nix
@@ -26,8 +26,6 @@
     machine.wait_for_unit("zammad-web.service")
     machine.wait_for_unit("zammad-websocket.service")
     machine.wait_for_unit("zammad-worker.service")
-    # wait for zammad to fully come up
-    machine.sleep(120)
 
     # without the grep the command does not produce valid utf-8 for some reason
     with subtest("welcome screen loads"):
