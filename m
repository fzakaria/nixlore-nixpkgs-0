From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] backrest.services.default: add systemd hardening
Date: Sun, 12 Jul 2026 11:33:26 +0000
Message-ID: <541020.patch.a2a65e2cb197@nixpkgs.nixlore.dev>
In-Reply-To: <541020@nixpkgs.nixlore.dev>
References: <541020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020/commits/a2a65e2cb1977e84f5a2be3f54542c5268ce109e
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ba/backrest/service.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/by-name/ba/backrest/service.nix b/pkgs/by-name/ba/backrest/service.nix
index dd5991c2f182..8edb1ee1d58d 100644
--- a/pkgs/by-name/ba/backrest/service.nix
+++ b/pkgs/by-name/ba/backrest/service.nix
@@ -106,6 +106,30 @@ in
         Environment = "HOME=${cfg.dataDir}";
         AmbientCapabilities = [ "CAP_DAC_READ_SEARCH" ];
         CapabilityBoundingSet = [ "CAP_DAC_READ_SEARCH" ];
+        NoNewPrivileges = true;
+        LockPersonality = true;
+        UMask = "0077";
+        DevicePolicy = "closed";
+        ProtectKernelLogs = true;
+        SystemCallArchitectures = "native";
+        RestrictSUIDSGID = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        SystemCallFilter = [
+          "~@reboot"
+          "~@swap"
+          "~@obsolete"
+          "~@mount"
+          "~@module"
+          "~@debug"
+          "~@cpu-emulation"
+          "~@clock"
+          "~@raw-io"
+          "~@privileged"
+          "~@resources"
+        ];
       };
     };
   };
