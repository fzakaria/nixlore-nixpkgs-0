From: "Karun Sandhu" <karun@sndh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/nvidia: use wantedBy instead of requiredBy for services
Date: Fri, 05 Sep 2025 13:29:49 +0000
Message-ID: <440422.patch.f969798768e7@nixpkgs.nixlore.dev>
In-Reply-To: <440422@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422/commits/f969798768e7aa7aa0e5ff8ab1d14660ae6db9dd
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is needed to correctly reflect the upstream services
---
 nixos/modules/hardware/video/nvidia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index b28a07816ed6..b6ec8474e12e 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -729,7 +729,7 @@ in
                   ExecStart = "${nvidia_x11.out}/bin/nvidia-sleep.sh '${state}'";
                 };
                 before = [ "systemd-${state}.service" ];
-                requiredBy = [ "systemd-${state}.service" ];
+                wantedBy = [ "systemd-${state}.service" ];
               };
             in
             lib.mkMerge [
@@ -747,7 +747,7 @@ in
                     ];
                   };
                   before = [ "systemd-suspend-then-hibernate.service" ];
-                  requiredBy = [ "systemd-suspend-then-hibernate.service" ];
+                  wantedBy = [ "systemd-suspend-then-hibernate.service" ];
                 };
                 nvidia-resume = (nvidiaService "resume") // {
                   before = [ ];
@@ -757,7 +757,7 @@ in
                     "systemd-hybrid-sleep.service"
                     "systemd-suspend-then-hibernate.service"
                   ];
-                  requiredBy = [
+                  wantedBy = [
                     "systemd-suspend.service"
                     "systemd-hibernate.service"
                     "systemd-hybrid-sleep.service"
