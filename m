From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nscd: harden nsncd service
Date: Mon, 23 Nov 2026 23:20:48 +0000
Message-ID: <592321.patch.ab330b72b396@nixpkgs.nixlore.dev>
In-Reply-To: <592321@nixpkgs.nixlore.dev>
References: <592321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592321/commits/ab330b72b39648d66047833ade1fc5c7455be2d3
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the sandbox that nsncd upstream ships in its own nsncd.service. NixOS writes its own unit and left these settings out. The score in `systemd-analyze security` drops from 8.2 EXPOSED to 3.1 OK.

Only nsncd gets them. glibc nscd starts as root and drops privileges itself, so it needs CAP_SETUID and CAP_SETGID.

Ref nixpkgs/#377827

Assisted-By: Claude Code Opus 5.5
---
 nixos/modules/services/system/nscd.nix | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index ad5ccbcd335a..748953f02b4d 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -9,6 +9,28 @@ let
   nssModulesPath = config.system.nssModules.path;
   cfg = config.services.nscd;
 
+  nsncdSandbox = {
+    CapabilityBoundingSet = "";
+    AmbientCapabilities = "";
+    PrivateDevices = true;
+    ProtectClock = true;
+    ProtectHostname = true;
+    ProtectKernelTunables = true;
+    ProtectKernelModules = true;
+    ProtectKernelLogs = true;
+    ProtectControlGroups = true;
+    LockPersonality = true;
+    RestrictRealtime = true;
+    RestrictNamespaces = true;
+    SystemCallArchitectures = "native";
+    RestrictAddressFamilies = [
+      "AF_UNIX"
+      "AF_INET"
+      "AF_INET6"
+      "AF_NETLINK"
+    ];
+  };
+
 in
 
 {
@@ -156,7 +178,8 @@ in
           "${cfg.package}/bin/nscd --invalidate group"
           "${cfg.package}/bin/nscd --invalidate hosts"
         ];
-      };
+      }
+      // lib.optionalAttrs cfg.enableNsncd nsncdSandbox;
     };
   };
 }
