From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/40] nixos/udev: fix PATH in initrd udev rules
Date: Fri, 23 Oct 2026 05:35:29 +0000
Message-ID: <577672.patch.19f931d784b8@nixpkgs.nixlore.dev>
In-Reply-To: <577672@nixpkgs.nixlore.dev>
References: <577672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577672/commits/19f931d784b811e65fa87422144c7b397ae35a03
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udevPath is expected to be the root of an env containing bin and sbin,
but for the initrd we passed the bin directory itself. This made the
initrd udev PATH point to .../initrd-bin-env/bin/bin and
.../initrd-bin-env/bin/sbin, which do not exist.
---
 nixos/modules/services/hardware/udev.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 65663997f590..fc7c7d02317f 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -87,7 +87,7 @@ let
             --replace-quiet /usr/bin/cat ${pkgs.coreutils}/bin/cat \
             --replace-quiet /usr/bin/basename ${pkgs.coreutils}/bin/basename 2>/dev/null
         ${lib.optionalString (initrdBin != null) ''
-          substituteInPlace $i --replace-quiet '/run/current-system/systemd' "${lib.removeSuffix "/bin" initrdBin}"
+          substituteInPlace $i --replace-quiet '/run/current-system/systemd' "${initrdBin}"
         ''}
         done
 
@@ -475,9 +475,9 @@ in
     boot.initrd.systemd.contents = {
       "/etc/udev/rules.d".source = udevRulesFor {
         name = "initrd-udev-rules";
-        initrdBin = config.boot.initrd.systemd.contents."/bin".source;
+        initrdBin = lib.removeSuffix "/bin" config.boot.initrd.systemd.contents."/bin".source;
         udevPackages = config.boot.initrd.services.udev.packages;
-        udevPath = config.boot.initrd.systemd.contents."/bin".source;
+        udevPath = lib.removeSuffix "/bin" config.boot.initrd.systemd.contents."/bin".source;
         udev = config.boot.initrd.systemd.package;
         systemd = config.boot.initrd.systemd.package;
         binPackages = config.boot.initrd.services.udev.binPackages ++ [
