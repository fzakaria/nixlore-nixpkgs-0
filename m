From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: enable runtime PM on device add too
Date: Thu, 12 Nov 2026 08:47:07 +0000
Message-ID: <587067.patch.94913d7a504e@nixpkgs.nixlore.dev>
In-Reply-To: <587067@nixpkgs.nixlore.dev>
References: <587067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587067/commits/94913d7a504ebb5e24c6afad790d1b98219d25a1
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fine-grained power management udev rule only sets power/control=auto on
the driver bind event. If the driver is already bound when udev starts, that
event is missed, and coldplug only replays "add". The GPU then stays at
power/control=on, never runtime-suspends, and keeps drawing power even when
idle.

Match "add|bind" so coldplug enables runtime PM as well.

Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 nixos/modules/hardware/video/nvidia.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 77461de17ca5..cc1d823ddc9c 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -844,9 +844,11 @@ in
               ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x040300", ATTR{remove}="1"
             ''
             + ''
-              # Enable runtime PM for NVIDIA VGA/3D controller devices on driver bind
-              ACTION=="bind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030000", TEST=="power/control", ATTR{power/control}="auto"
-              ACTION=="bind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030200", TEST=="power/control", ATTR{power/control}="auto"
+              # Enable runtime PM for NVIDIA VGA/3D controller devices on driver bind.
+              # Also match "add": if the driver is already bound when udev starts,
+              # the bind event is missed and coldplug only replays "add".
+              ACTION=="add|bind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030000", TEST=="power/control", ATTR{power/control}="auto"
+              ACTION=="add|bind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030200", TEST=="power/control", ATTR{power/control}="auto"
 
               # Disable runtime PM for NVIDIA VGA/3D controller devices on driver unbind
               ACTION=="unbind", SUBSYSTEM=="pci", ATTR{vendor}=="0x10de", ATTR{class}=="0x030000", TEST=="power/control", ATTR{power/control}="on"
