From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] nixos/tests/firefoxpwa: run with nspawn
Date: Fri, 17 Jul 2026 22:48:50 +0000
Message-ID: <543078.patch.92dfea23cde3@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/92dfea23cde3760a13c6472397de330371172eb1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test only requires X11 and does not rely on VM-specific
functionality. Run it in a container now that nspawn tests support X11
applications.

virtualisation.diskSize only sizes the QEMU disk image. Remove its
Jellyfin override because nspawn stores the container root in a
directory on the builder filesystem rather than in a fixed-size virtual
disk.

Assisted-by: Codex gpt-5.6-sol xhigh
---
 nixos/tests/firefoxpwa.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/firefoxpwa.nix b/nixos/tests/firefoxpwa.nix
index b8cf0578da08..a0bc1d5a5ffe 100644
--- a/nixos/tests/firefoxpwa.nix
+++ b/nixos/tests/firefoxpwa.nix
@@ -4,7 +4,7 @@
   name = "firefoxpwa";
   meta.maintainers = with lib.maintainers; [ camillemndn ];
 
-  nodes.machine =
+  containers.machine =
     { pkgs, ... }:
     {
       imports = [ ./common/x11.nix ];
@@ -19,8 +19,6 @@
       };
 
       services.jellyfin.enable = true;
-      # Jellyfin requires at least 2 GB of disk space
-      virtualisation.diskSize = 3 * 1024; # 3 GB
     };
 
   enableOCR = true;
