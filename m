From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: include all rules from systemd in /etc
Date: Thu, 03 Sep 2026 16:33:14 +0000
Message-ID: <559314.rc3926572080@nixpkgs.nixlore.dev>
In-Reply-To: <559314.rc3922445073@nixpkgs.nixlore.dev>
References: <559314@nixpkgs.nixlore.dev> <559314.rc3922445073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559314#discussion_r3926572080
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -60,7 +53,7 @@ let
>            # We only include the out output here to avoid needing to include all
>            # other outputs in the installer tests as well
>            # We only need the udevadm command anyway
> -          pkgs.buildPackages.systemdMinimal.out
> +          config.systemd.package.out

Like, i'd suggest something like this (untested):
```diff
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 95e74ebc7bf5..10ea4dc45834 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -49,12 +49,8 @@ let
         allowSubstitutes = false;
         packages = lib.unique (map toString udevPackages);
 
-        nativeBuildInputs = [
-          # We only include the out output here to avoid needing to include all
-          # other outputs in the installer tests as well
-          # We only need the udevadm command anyway
-          config.systemd.package.out
-        ];
+        nativeInstallCheckInputs = lib.optional (lib.versionAtLeast systemd.version pkgs.buildPackages.systemdMinimal.version) pkgs.buildPackages.udevCheckHook;
+        doInstallCheck = true;
       }
       ''
         mkdir -p $out
@@ -149,11 +145,6 @@ let
           exit 1
         fi
 
-        # Verify all the udev rules
-        echo "Verifying udev rules using udevadm verify..."
-        udevadm verify --resolve-names=late --no-style $out
-        echo "OK"
-
         # If auto-configuration is disabled, then remove
         # udev's 80-drivers.rules file, which contains rules for
         # automatically calling modprobe.
```
