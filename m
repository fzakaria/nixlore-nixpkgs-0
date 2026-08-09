From: "argothiel" <13932353+argothiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/installer: add hyperv_keyboard to minimal ISO initrd
Date: Sun, 09 Aug 2026 18:21:12 +0000
Message-ID: <550866.patch.9e0d30495a9c@nixpkgs.nixlore.dev>
In-Reply-To: <550866@nixpkgs.nixlore.dev>
References: <550866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550866/commits/9e0d30495a9ccc2983d3f7b5c433fcf24639407a
X-GitHub-Login: argothiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the system load fails, the emergency shell starts and the keyboard
support is needed. Thus, add the keyboard support for Hyper-V, to
support such a scenario.
---
 nixos/modules/installer/cd-dvd/installation-cd-minimal.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
index 8f019d3d80ac..c7b238b7d127 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
@@ -17,5 +17,9 @@
 
   fonts.fontconfig.enable = lib.mkOverride 500 false;
 
+  # keyboard support is required at the initrd level for the emergency shell,
+  # in case of a system load failure
+  boot.initrd.availableKernelModules = [ "hyperv_keyboard" ];
+
   isoImage.edition = lib.mkOverride 500 "minimal";
 }
