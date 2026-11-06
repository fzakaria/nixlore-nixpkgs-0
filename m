From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/zammad: use systemd notify and watchdog features
Date: Fri, 06 Nov 2026 10:59:29 +0000
Message-ID: <583972.patch.25c2188438e2@nixpkgs.nixlore.dev>
In-Reply-To: <583972@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972/commits/25c2188438e2f33fe944c6bdde841754d59f6fc9
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/zammad.nix | 3 +++
 nixos/tests/zammad.nix                        | 2 --
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
index cbfade9aa41f..303d059cb390 100644
--- a/nixos/modules/services/development/zammad.nix
+++ b/nixos/modules/services/development/zammad.nix
@@ -331,6 +331,9 @@ in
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
