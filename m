From: =?utf-8?q?Bruno_Adel=C3=A9?= <brunoadele@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_10/14]_=E2=80=A2_nixos/facter:_factorize_hardware.facter?= =?utf-8?q?_changes_assignments?=
Date: Tue, 09 Jun 2026 16:49:46 +0000
Message-ID: <530006.patch.adda96b74915@nixpkgs.nixlore.dev>
In-Reply-To: <530006@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006/commits/adda96b74915d8aea4f3b70988ba32de926bf47c
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - add mkFacterAssignment to facter lib
  - replace direct hardware.facter.changes definitions in facter modules
  - pass facterValue only when debug output must differ from module values
---
 nixos/modules/hardware/facter/amd-cpu.nix     |  49 +++++---
 nixos/modules/hardware/facter/bluetooth.nix   |  18 +--
 nixos/modules/hardware/facter/boot.nix        |  18 +--
 nixos/modules/hardware/facter/camera/ipu6.nix |  25 ++--
 nixos/modules/hardware/facter/disk.nix        |  14 +--
 .../hardware/facter/fingerprint/default.nix   |  15 +--
 nixos/modules/hardware/facter/firmware.nix    |  50 ++++----
 .../modules/hardware/facter/graphics/amd.nix  |  14 +--
 .../hardware/facter/graphics/default.nix      |  27 +++--
 nixos/modules/hardware/facter/keyboard.nix    |  15 ++-
 nixos/modules/hardware/facter/lib.nix         |  15 +++
 .../hardware/facter/networking/default.nix    |  28 +++--
 .../hardware/facter/networking/initrd.nix     |  15 ++-
 .../hardware/facter/networking/intel.nix      |  32 +++--
 .../hardware/facter/virtualisation.nix        | 113 ++++++++++++------
 15 files changed, 275 insertions(+), 173 deletions(-)

diff --git a/nixos/modules/hardware/facter/amd-cpu.nix b/nixos/modules/hardware/facter/amd-cpu.nix
index db1b0f0fe5b3..e4568b5872ad 100644
--- a/nixos/modules/hardware/facter/amd-cpu.nix
+++ b/nixos/modules/hardware/facter/amd-cpu.nix
@@ -20,24 +20,35 @@ let
     (lib.versionAtLeast kver "5.17") && (lib.versionOlder kver "6.1")
   ) [ "amd-pstate" ];
 in
-lib.mkIf (config.hardware.facter.enable && isBaremetal && hasAmdCpu) {
-  boot = lib.mkMerge [
-    (lib.mkIf ((lib.versionAtLeast kver "5.17") && (lib.versionOlder kver "6.1")) {
-      kernelParams = amdPstateKernelParams;
-      kernelModules = amdPstateKernelModules;
-    })
-    (lib.mkIf ((lib.versionAtLeast kver "6.1") && (lib.versionOlder kver "6.3")) {
-      kernelParams = amdPstateKernelParams;
-    })
-    (lib.mkIf (lib.versionAtLeast kver "6.3") {
-      kernelParams = amdPstateKernelParams;
+lib.mkIf (config.hardware.facter.enable && isBaremetal && hasAmdCpu) (
+  lib.mkMerge [
+    {
+      boot = lib.mkMerge [
+        (lib.mkIf ((lib.versionAtLeast kver "5.17") && (lib.versionOlder kver "6.1")) {
+          kernelParams = amdPstateKernelParams;
+          kernelModules = amdPstateKernelModules;
+        })
+        (lib.mkIf ((lib.versionAtLeast kver "6.1") && (lib.versionOlder kver "6.3")) {
+          kernelParams = amdPstateKernelParams;
+        })
+        (lib.mkIf (lib.versionAtLeast kver "6.3") {
+          kernelParams = amdPstateKernelParams;
+        })
+      ];
+    }
+
+    (facterLib.mkFacterAssignment {
+      moduleName = "amd-cpu";
+      path = "boot.kernelParams";
+      value = amdPstateKernelParams;
     })
-  ];
 
-  hardware.facter.changes = {
-    "boot.kernelParams"."amd-cpu" = amdPstateKernelParams;
-  }
-  // lib.optionalAttrs (amdPstateKernelModules != [ ]) {
-    "boot.kernelModules"."amd-cpu" = amdPstateKernelModules;
-  };
-}
+    (lib.mkIf (amdPstateKernelModules != [ ]) (
+      facterLib.mkFacterAssignment {
+        moduleName = "amd-cpu";
+        path = "boot.kernelModules";
+        value = amdPstateKernelModules;
+      }
+    ))
+  ]
+)
diff --git a/nixos/modules/hardware/facter/bluetooth.nix b/nixos/modules/hardware/facter/bluetooth.nix
index 1503dd415b3f..acdbf2c87189 100644
--- a/nixos/modules/hardware/facter/bluetooth.nix
+++ b/nixos/modules/hardware/facter/bluetooth.nix
@@ -1,4 +1,7 @@
 { lib, config, ... }:
+let
+  facterLib = import ./lib.nix lib;
+in
 {
   options.hardware.facter.detected.bluetooth.enable =
     lib.mkEnableOption "Enable the Facter bluetooth module"
@@ -7,11 +10,12 @@
       defaultText = "hardware dependent";
     };
 
-  config = lib.mkIf config.hardware.facter.detected.bluetooth.enable {
-    hardware.bluetooth.enable = lib.mkDefault true;
-
-    hardware.facter.changes = {
-      "hardware.bluetooth.enable".bluetooth = true;
-    };
-  };
+  config = lib.mkIf config.hardware.facter.detected.bluetooth.enable (
+    facterLib.mkFacterAssignment {
+      moduleName = "bluetooth";
+      path = "hardware.bluetooth.enable";
+      value = lib.mkDefault true;
+      facterValue = true;
+    }
+  );
 }
diff --git a/nixos/modules/hardware/facter/boot.nix b/nixos/modules/hardware/facter/boot.nix
index 4c806976e948..987528dd9738 100644
--- a/nixos/modules/hardware/facter/boot.nix
+++ b/nixos/modules/hardware/facter/boot.nix
@@ -3,17 +3,21 @@
   lib,
   ...
 }:
+let
+  facterLib = import ./lib.nix lib;
+in
 {
   options.hardware.facter.detected.uefi.supported = lib.mkEnableOption "the facter uefi module" // {
     default = config.hardware.facter.report.uefi.supported or false;
     defaultText = "hardware dependent";
   };
 
-  config = lib.mkIf config.hardware.facter.detected.uefi.supported {
-    boot.loader.grub.efiSupport = lib.mkDefault true;
-
-    hardware.facter.changes = {
-      "boot.loader.grub.efiSupport".boot = true;
-    };
-  };
+  config = lib.mkIf config.hardware.facter.detected.uefi.supported (
+    facterLib.mkFacterAssignment {
+      moduleName = "boot";
+      path = "boot.loader.grub.efiSupport";
+      value = lib.mkDefault true;
+      facterValue = true;
+    }
+  );
 }
diff --git a/nixos/modules/hardware/facter/camera/ipu6.nix b/nixos/modules/hardware/facter/camera/ipu6.nix
index f484549e0763..8238d7bd3ee5 100644
--- a/nixos/modules/hardware/facter/camera/ipu6.nix
+++ b/nixos/modules/hardware/facter/camera/ipu6.nix
@@ -99,17 +99,20 @@ in
     };
 
   config = lib.mkMerge [
-    (lib.mkIf detected.camera.ipu6.enable {
-      hardware.ipu6 = {
-        enable = true;
-        platform = ipu6Platform;
-      };
-
-      hardware.facter.changes = {
-        "hardware.ipu6.enable".ipu6 = true;
-        "hardware.ipu6.platform".ipu6 = ipu6Platform;
-      };
-    })
+    (lib.mkIf detected.camera.ipu6.enable (
+      lib.mkMerge [
+        (facterLib.mkFacterAssignment {
+          moduleName = "ipu6";
+          path = "hardware.ipu6.enable";
+          value = true;
+        })
+        (facterLib.mkFacterAssignment {
+          moduleName = "ipu6";
+          path = "hardware.ipu6.platform";
+          value = ipu6Platform;
+        })
+      ]
+    ))
     {
       warnings =
         let
diff --git a/nixos/modules/hardware/facter/disk.nix b/nixos/modules/hardware/facter/disk.nix
index d3e19a3a6924..eb7e5632ff6b 100644
--- a/nixos/modules/hardware/facter/disk.nix
+++ b/nixos/modules/hardware/facter/disk.nix
@@ -22,11 +22,11 @@ in
     '';
   };
 
-  config = lib.mkIf config.hardware.facter.enable {
-    boot.initrd.availableKernelModules = config.hardware.facter.detected.boot.disk.kernelModules;
-
-    hardware.facter.changes = {
-      "boot.initrd.availableKernelModules".disk = config.hardware.facter.detected.boot.disk.kernelModules;
-    };
-  };
+  config = lib.mkIf config.hardware.facter.enable (
+    facterLib.mkFacterAssignment {
+      moduleName = "disk";
+      path = "boot.initrd.availableKernelModules";
+      value = config.hardware.facter.detected.boot.disk.kernelModules;
+    }
+  );
 }
diff --git a/nixos/modules/hardware/facter/fingerprint/default.nix b/nixos/modules/hardware/facter/fingerprint/default.nix
index 091700d88fe8..ee3a2e93250c 100644
--- a/nixos/modules/hardware/facter/fingerprint/default.nix
+++ b/nixos/modules/hardware/facter/fingerprint/default.nix
@@ -31,11 +31,12 @@ in
     defaultText = "hardware dependent";
   };
 
-  config = lib.mkIf config.hardware.facter.detected.fingerprint.enable {
-    services.fprintd.enable = lib.mkDefault true;
-
-    hardware.facter.changes = {
-      "services.fprintd.enable".fingerprint = true;
-    };
-  };
+  config = lib.mkIf config.hardware.facter.detected.fingerprint.enable (
+    facterLib.mkFacterAssignment {
+      moduleName = "fingerprint";
+      path = "services.fprintd.enable";
+      value = lib.mkDefault true;
+      facterValue = true;
+    }
+  );
 }
diff --git a/nixos/modules/hardware/facter/firmware.nix b/nixos/modules/hardware/facter/firmware.nix
index 2fc0f3b713a0..be5cd5738bbf 100644
--- a/nixos/modules/hardware/facter/firmware.nix
+++ b/nixos/modules/hardware/facter/firmware.nix
@@ -8,27 +8,35 @@ let
   hasIntelCpu = facterLib.hasIntelCpu report;
 in
 {
-  config = lib.mkIf (config.hardware.facter.enable && isBaremetal) {
-    # none (e.g. bare-metal)
-    # provide firmware for devices that might not have been detected by nixos-facter
-    hardware.enableRedistributableFirmware = lib.mkDefault true;
+  config = lib.mkIf (config.hardware.facter.enable && isBaremetal) (
+    lib.mkMerge [
+      # none (e.g. bare-metal)
+      # provide firmware for devices that might not have been detected by nixos-facter
+      (facterLib.mkFacterAssignment {
+        moduleName = "firmware";
+        path = "hardware.enableRedistributableFirmware";
+        value = lib.mkDefault true;
+        facterValue = true;
+      })
 
-    # update microcode
-    hardware.cpu.amd.updateMicrocode = lib.mkIf hasAmdCpu (
-      lib.mkDefault config.hardware.enableRedistributableFirmware
-    );
-    hardware.cpu.intel.updateMicrocode = lib.mkIf hasIntelCpu (
-      lib.mkDefault config.hardware.enableRedistributableFirmware
-    );
+      # update microcode
+      (lib.mkIf hasAmdCpu (
+        facterLib.mkFacterAssignment {
+          moduleName = "firmware";
+          path = "hardware.cpu.amd.updateMicrocode";
+          value = lib.mkDefault config.hardware.enableRedistributableFirmware;
+          facterValue = true;
+        }
+      ))
 
-    hardware.facter.changes = {
-      "hardware.enableRedistributableFirmware".firmware = true;
-    }
-    // lib.optionalAttrs hasAmdCpu {
-      "hardware.cpu.amd.updateMicrocode".firmware = true;
-    }
-    // lib.optionalAttrs hasIntelCpu {
-      "hardware.cpu.intel.updateMicrocode".firmware = true;
-    };
-  };
+      (lib.mkIf hasIntelCpu (
+        facterLib.mkFacterAssignment {
+          moduleName = "firmware";
+          path = "hardware.cpu.intel.updateMicrocode";
+          value = lib.mkDefault config.hardware.enableRedistributableFirmware;
+          facterValue = true;
+        }
+      ))
+    ]
+  );
 }
diff --git a/nixos/modules/hardware/facter/graphics/amd.nix b/nixos/modules/hardware/facter/graphics/amd.nix
index fe0f5ebc01d7..86633f2156d9 100644
--- a/nixos/modules/hardware/facter/graphics/amd.nix
+++ b/nixos/modules/hardware/facter/graphics/amd.nix
@@ -12,11 +12,11 @@ in
       defaultText = "hardware dependent";
     };
   };
-  config = lib.mkIf (config.hardware.facter.enable && cfg.enable) {
-    services.xserver.videoDrivers = [ "modesetting" ];
-
-    hardware.facter.changes = {
-      "services.xserver.videoDrivers"."graphics-amd" = [ "modesetting" ];
-    };
-  };
+  config = lib.mkIf (config.hardware.facter.enable && cfg.enable) (
+    facterLib.mkFacterAssignment {
+      moduleName = "graphics-amd";
+      path = "services.xserver.videoDrivers";
+      value = [ "modesetting" ];
+    }
+  );
 }
diff --git a/nixos/modules/hardware/facter/graphics/default.nix b/nixos/modules/hardware/facter/graphics/default.nix
index c66edd8151a4..93d19cb8d5d9 100644
--- a/nixos/modules/hardware/facter/graphics/default.nix
+++ b/nixos/modules/hardware/facter/graphics/default.nix
@@ -34,18 +34,19 @@ in
   };
 
   config = lib.mkIf (config.hardware.facter.enable && cfg.enable) (
-    {
-      boot.initrd.kernelModules = config.hardware.facter.detected.boot.graphics.kernelModules;
-      hardware.facter.changes = {
-        "boot.initrd.kernelModules".graphics = config.hardware.facter.detected.boot.graphics.kernelModules;
-        "${graphicsEnableOption}".graphics = true;
-      };
-    }
-    // (
-      if lib.versionOlder lib.version "24.11pre" then
-        { hardware.opengl.enable = lib.mkDefault true; }
-      else
-        { hardware.graphics.enable = lib.mkDefault true; }
-    )
+    lib.mkMerge [
+      (facterLib.mkFacterAssignment {
+        moduleName = "graphics";
+        path = "boot.initrd.kernelModules";
+        value = config.hardware.facter.detected.boot.graphics.kernelModules;
+      })
+
+      (facterLib.mkFacterAssignment {
+        moduleName = "graphics";
+        path = graphicsEnableOption;
+        value = lib.mkDefault true;
+        facterValue = true;
+      })
+    ]
   );
 }
diff --git a/nixos/modules/hardware/facter/keyboard.nix b/nixos/modules/hardware/facter/keyboard.nix
index 3b32f991487d..1f020556456a 100644
--- a/nixos/modules/hardware/facter/keyboard.nix
+++ b/nixos/modules/hardware/facter/keyboard.nix
@@ -15,12 +15,11 @@ in
     '';
   };
 
-  config = lib.mkIf config.hardware.facter.enable {
-    boot.initrd.availableKernelModules = config.hardware.facter.detected.boot.keyboard.kernelModules;
-
-    hardware.facter.changes = {
-      "boot.initrd.availableKernelModules".keyboard =
-        config.hardware.facter.detected.boot.keyboard.kernelModules;
-    };
-  };
+  config = lib.mkIf config.hardware.facter.enable (
+    facterLib.mkFacterAssignment {
+      moduleName = "keyboard";
+      path = "boot.initrd.availableKernelModules";
+      value = config.hardware.facter.detected.boot.keyboard.kernelModules;
+    }
+  );
 }
diff --git a/nixos/modules/hardware/facter/lib.nix b/nixos/modules/hardware/facter/lib.nix
index db9f70b71b76..e05c48a5fc35 100644
--- a/nixos/modules/hardware/facter/lib.nix
+++ b/nixos/modules/hardware/facter/lib.nix
@@ -45,12 +45,27 @@ let
       "0${hex}"
     else
       hex;
+
+  mkFacterAssignment =
+    {
+      moduleName,
+      path,
+      value,
+      facterValue ? value,
+    }:
+    lib.mkMerge [
+      (lib.setAttrByPath (lib.splitString "." path) value)
+      {
+        hardware.facter.changes = lib.setAttrByPath [ path moduleName ] facterValue;
+      }
+    ];
 in
 {
   inherit
     hasCpu
     collectDrivers
     toZeroPaddedHex
+    mkFacterAssignment
     ;
 
   hasAmdCpu = hasCpu "AuthenticAMD";
diff --git a/nixos/modules/hardware/facter/networking/default.nix b/nixos/modules/hardware/facter/networking/default.nix
index c79b641acad7..85ad1dd127f5 100644
--- a/nixos/modules/hardware/facter/networking/default.nix
+++ b/nixos/modules/hardware/facter/networking/default.nix
@@ -1,5 +1,6 @@
 { config, lib, ... }:
 let
+  facterLib = import ../lib.nix lib;
   # Filter network interfaces from facter report to only those suitable for DHCP
   physicalInterfaces = lib.filter (
     iface:
@@ -61,15 +62,22 @@ in
       ];
     };
   };
-  config = lib.mkIf (config.hardware.facter.enable && config.hardware.facter.detected.dhcp.enable) {
-    networking.useDHCP = lib.mkDefault true;
+  config = lib.mkIf (config.hardware.facter.enable && config.hardware.facter.detected.dhcp.enable) (
+    lib.mkMerge [
+      (facterLib.mkFacterAssignment {
+        moduleName = "networking";
+        path = "networking.useDHCP";
+        value = lib.mkDefault true;
+        facterValue = true;
+      })
 
-    # Per-interface DHCP configuration
-    networking.interfaces = perInterfaceConfig;
-
-    hardware.facter.changes = {
-      "networking.useDHCP".networking = true;
-      "networking.interfaces".networking = perInterfaceChanges;
-    };
-  };
+      # Per-interface DHCP configuration
+      (facterLib.mkFacterAssignment {
+        moduleName = "networking";
+        path = "networking.interfaces";
+        value = perInterfaceConfig;
+        facterValue = perInterfaceChanges;
+      })
+    ]
+  );
 }
diff --git a/nixos/modules/hardware/facter/networking/initrd.nix b/nixos/modules/hardware/facter/networking/initrd.nix
index 6113da2936c9..63b40bcce82d 100644
--- a/nixos/modules/hardware/facter/networking/initrd.nix
+++ b/nixos/modules/hardware/facter/networking/initrd.nix
@@ -14,12 +14,11 @@ in
     '';
   };
 
-  config = lib.mkIf (config.hardware.facter.enable && config.boot.initrd.network.enable) {
-    boot.initrd.kernelModules = config.hardware.facter.detected.boot.initrd.networking.kernelModules;
-
-    hardware.facter.changes = {
-      "boot.initrd.kernelModules"."networking-initrd" =
-        config.hardware.facter.detected.boot.initrd.networking.kernelModules;
-    };
-  };
+  config = lib.mkIf (config.hardware.facter.enable && config.boot.initrd.network.enable) (
+    facterLib.mkFacterAssignment {
+      moduleName = "networking-initrd";
+      path = "boot.initrd.kernelModules";
+      value = config.hardware.facter.detected.boot.initrd.networking.kernelModules;
+    }
+  );
 }
diff --git a/nixos/modules/hardware/facter/networking/intel.nix b/nixos/modules/hardware/facter/networking/intel.nix
index acab2b834a0f..03e6c0c7dbe0 100644
--- a/nixos/modules/hardware/facter/networking/intel.nix
+++ b/nixos/modules/hardware/facter/networking/intel.nix
@@ -1,5 +1,6 @@
 { lib, config, ... }:
 let
+  facterLib = import ../lib.nix lib;
   inherit (config.hardware.facter) report;
   cfg = config.hardware.facter.detected.networking.intel;
 in
@@ -49,17 +50,26 @@ in
     };
   };
 
-  config = lib.mkIf config.hardware.facter.enable {
-    networking.enableIntel2200BGFirmware = lib.mkIf cfg._2200BG.enable (lib.mkDefault true);
-    hardware.enableRedistributableFirmware = lib.mkIf cfg._3945ABG.enable (lib.mkDefault true);
+  config = lib.mkIf config.hardware.facter.enable (
+    lib.mkMerge [
+      (lib.mkIf cfg._2200BG.enable (
+        facterLib.mkFacterAssignment {
+          moduleName = "networking-intel";
+          path = "networking.enableIntel2200BGFirmware";
+          value = lib.mkDefault true;
+          facterValue = true;
+        }
+      ))
 
-    hardware.facter.changes =
-      lib.optionalAttrs cfg._2200BG.enable {
-        "networking.enableIntel2200BGFirmware"."networking-intel" = true;
-      }
-      // lib.optionalAttrs cfg._3945ABG.enable {
-        "hardware.enableRedistributableFirmware"."networking-intel" = true;
-      };
-  };
+      (lib.mkIf cfg._3945ABG.enable (
+        facterLib.mkFacterAssignment {
+          moduleName = "networking-intel";
+          path = "hardware.enableRedistributableFirmware";
+          value = lib.mkDefault true;
+          facterValue = true;
+        }
+      ))
+    ]
+  );
 
 }
diff --git a/nixos/modules/hardware/facter/virtualisation.nix b/nixos/modules/hardware/facter/virtualisation.nix
index c9d29456ee41..9a0fbd835e0e 100644
--- a/nixos/modules/hardware/facter/virtualisation.nix
+++ b/nixos/modules/hardware/facter/virtualisation.nix
@@ -5,6 +5,7 @@
   ...
 }:
 let
+  facterLib = import ./lib.nix lib;
   inherit (config.hardware.facter) report;
   cfg = config.hardware.facter.detected.virtualisation;
   hasCPUFeature =
@@ -81,46 +82,84 @@ in
     };
   };
 
-  config = lib.mkIf config.hardware.facter.enable {
+  config = lib.mkIf config.hardware.facter.enable (
+    lib.mkMerge [
+      {
+        # KVM support
+        boot.kernelModules = kvmKernelModules;
 
-    # KVM support
-    boot.kernelModules = kvmKernelModules;
+        # virtio & qemu
+        boot.initrd = {
+          kernelModules = qemuInitrdKernelModules;
+          availableKernelModules = qemuAvailableKernelModules;
+        };
 
-    # virtio & qemu
-    boot.initrd = {
-      kernelModules = qemuInitrdKernelModules;
-      availableKernelModules = qemuAvailableKernelModules;
-    };
+        virtualisation = {
+          # oracle
+          virtualbox.guest.enable = lib.mkIf cfg.oracle.enable (lib.mkDefault true);
+          # hyper-v
+          hypervGuest.enable = lib.mkIf cfg.hyperv.enable (lib.mkDefault true);
+        };
 
-    virtualisation = {
-      # oracle
-      virtualbox.guest.enable = lib.mkIf cfg.oracle.enable (lib.mkDefault true);
-      # hyper-v
-      hypervGuest.enable = lib.mkIf cfg.hyperv.enable (lib.mkDefault true);
-    };
+        # parallels
+        hardware.parallels.enable = lib.mkIf cfg.parallels.enable (lib.mkDefault true);
+        nixpkgs.config = lib.mkIf (!options.nixpkgs.pkgs.isDefined && cfg.parallels.enable) {
+          allowUnfreePackages = [ "prl-tools" ];
+        };
+      }
 
-    # parallels
-    hardware.parallels.enable = lib.mkIf cfg.parallels.enable (lib.mkDefault true);
-    nixpkgs.config = lib.mkIf (!options.nixpkgs.pkgs.isDefined && cfg.parallels.enable) {
-      allowUnfreePackages = [ "prl-tools" ];
-    };
+      (facterLib.mkFacterAssignment {
+        moduleName = "virtualisation";
+        path = "boot.kernelModules";
+        value = kvmKernelModules;
+      })
 
-    hardware.facter.changes = {
-      "boot.kernelModules".virtualisation = kvmKernelModules;
-      "boot.initrd.kernelModules".virtualisation = qemuInitrdKernelModules;
-      "boot.initrd.availableKernelModules".virtualisation = qemuAvailableKernelModules;
-    }
-    // lib.optionalAttrs cfg.oracle.enable {
-      "virtualisation.virtualbox.guest.enable" = true;
-    }
-    // lib.optionalAttrs cfg.hyperv.enable {
-      "virtualisation.hypervGuest.enable" = true;
-    }
-    // lib.optionalAttrs cfg.parallels.enable {
-      "hardware.parallels.enable" = true;
-    }
-    // lib.optionalAttrs (!options.nixpkgs.pkgs.isDefined && cfg.parallels.enable) {
-      "nixpkgs.config.allowUnfreePackages" = [ "prl-tools" ];
-    };
-  };
+      (facterLib.mkFacterAssignment {
+        moduleName = "virtualisation";
+        path = "boot.initrd.kernelModules";
+        value = qemuInitrdKernelModules;
+      })
+
+      (facterLib.mkFacterAssignment {
+        moduleName = "virtualisation";
+        path = "boot.initrd.availableKernelModules";
+        value = qemuAvailableKernelModules;
+      })
+
+      (lib.mkIf cfg.oracle.enable (
+        facterLib.mkFacterAssignment {
+          moduleName = "virtualisation";
+          path = "virtualisation.virtualbox.guest.enable";
+          value = lib.mkDefault true;
+          facterValue = true;
+        }
+      ))
+
+      (lib.mkIf cfg.hyperv.enable (
+        facterLib.mkFacterAssignment {
+          moduleName = "virtualisation";
+          path = "virtualisation.hypervGuest.enable";
+          value = lib.mkDefault true;
+          facterValue = true;
+        }
+      ))
+
+      (lib.mkIf cfg.parallels.enable (
+        facterLib.mkFacterAssignment {
+          moduleName = "virtualisation";
+          path = "hardware.parallels.enable";
+          value = lib.mkDefault true;
+          facterValue = true;
+        }
+      ))
+
+      (lib.mkIf (!options.nixpkgs.pkgs.isDefined && cfg.parallels.enable) (
+        facterLib.mkFacterAssignment {
+          moduleName = "virtualisation";
+          path = "nixpkgs.config.allowUnfreePackages";
+          value = [ "prl-tools" ];
+        }
+      ))
+    ]
+  );
 }
