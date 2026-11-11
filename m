From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ananicy: remove mkForce requirement in config and cgroup management issue
Date: Wed, 11 Nov 2026 14:02:42 +0000
Message-ID: <586732.patch.9f4265641218@nixpkgs.nixlore.dev>
In-Reply-To: <586732@nixpkgs.nixlore.dev>
References: <586732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586732/commits/9f42656412183291089936fe0ca525b30ddccec1
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

​Delegate=yes tells systemd to delegate management of the cgroup subtree
to the service.
This allows ananicy-cpp to create, modify, and manage its own cgroups
for the processes it handles,
without conflicting with systemd’s overall cgroup management.

Fixes #548648

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 nixos/modules/services/misc/ananicy.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
index 38f16d99bb4b..0878fa2bfd41 100644
--- a/nixos/modules/services/misc/ananicy.nix
+++ b/nixos/modules/services/misc/ananicy.nix
@@ -152,7 +152,7 @@ in
           {
             # https://gitlab.com/ananicy-cpp/ananicy-cpp/-/blob/master/src/config.cpp#L12
             loglevel = mkOD "warn"; # default is info but its spammy
-            cgroup_realtime_workaround = true;
+            cgroup_realtime_workaround = mkOD true;
             log_applied_rule = mkOD false;
           }
         else
@@ -167,6 +167,7 @@ in
       packages = [ cfg.package ];
       services."${servicename}" = {
         wantedBy = [ "default.target" ];
+        serviceConfig.Delegate = "yes";
       };
     };
   };
