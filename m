From: "Yethal" <26117918+Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oci-containers: set Restart to on-failure
Date: Wed, 25 Feb 2026 02:31:27 +0000
Message-ID: <493889.patch.599a845a8c50@nixpkgs.nixlore.dev>
In-Reply-To: <493889@nixpkgs.nixlore.dev>
References: <493889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493889/commits/599a845a8c5019c3c1747dff6076b57f3a7d6f95
X-GitHub-Login: pkoenig10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f32dc452c8f2b3fc9925daabf9bf576a6174bda5)
---
 nixos/modules/virtualisation/oci-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index aafe54d50729..d7b878884de2 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -536,7 +536,7 @@ let
         ExecStartPre = [ "${preStartScript}/bin/pre-start" ];
         TimeoutStartSec = 0;
         TimeoutStopSec = 120;
-        Restart = "always";
+        Restart = "on-failure";
       }
       // optionalAttrs (cfg.backend == "podman") {
         Environment = "PODMAN_SYSTEMD_UNIT=%n";
