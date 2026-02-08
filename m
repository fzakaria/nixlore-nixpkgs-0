From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: prepare the removal of some patches
Date: Sun, 08 Feb 2026 23:35:56 +0000
Message-ID: <488523.c3868564841@nixpkgs.nixlore.dev>
In-Reply-To: <488523@nixpkgs.nixlore.dev>
References: <488523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488523#issuecomment-3868564841
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to actually test if this still works if the relevant patches are removed, you can do it by applying the following patch to a Nixpkgs tree and executing arbitrary systemd tests:

```patch
diff --git i/nixos/modules/module-list.nix w/nixos/modules/module-list.nix
index d6725e526a32..032732114c5c 100644
--- i/nixos/modules/module-list.nix
+++ w/nixos/modules/module-list.nix
@@ -1995,4 +1995,5 @@
       ./image/repart.nix
     ];
   }
+  ({pkgs, ... }: { systemd.package = pkgs.systemdTest; })
 ]
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index c84933191769..89f5efbfaca6 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -9247,6 +9247,30 @@ with pkgs;
   systemdUkify = systemd.override {
     withUkify = true;
   };
+  systemdTest = systemd.overrideAttrs (finalAttrs: previousAttrs: {
+    patches = [
+      # ../os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch
+      ../os-specific/linux/systemd/0002-Don-t-try-to-unmount-nix-or-nix-store.patch
+      # ../os-specific/linux/systemd/0003-Fix-NixOS-containers.patch
+      ../os-specific/linux/systemd/0004-Add-some-NixOS-specific-unit-directories.patch
+      ../os-specific/linux/systemd/0005-Get-rid-of-a-useless-message-in-user-sessions.patch
+      ../os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
+      ../os-specific/linux/systemd/0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
+      ../os-specific/linux/systemd/0008-localectl-use-etc-X11-xkb-for-list-x11.patch
+      ../os-specific/linux/systemd/0009-add-rootprefix-to-lookup-dir-paths.patch
+      ../os-specific/linux/systemd/0010-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch
+      ../os-specific/linux/systemd/0011-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
+      ../os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
+      # ../os-specific/linux/systemd/0013-inherit-systemd-environment-when-calling-generators.patch
+      ../os-specific/linux/systemd/0014-core-don-t-taint-on-unmerged-usr.patch
+      ../os-specific/linux/systemd/0015-tpm2_context_init-fix-driver-name-checking.patch
+      ../os-specific/linux/systemd/0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch
+      ../os-specific/linux/systemd/0017-meson.build-do-not-create-systemdstatedir.patch
+      ../os-specific/linux/systemd/0018-meson-Don-t-link-ssh-dropins.patch
+      ../os-specific/linux/systemd/0019-install-unit_file_exists_full-follow-symlinks.patch
+      ../os-specific/linux/systemd/0020-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
+    ];
+  });

   udev = if lib.meta.availableOn stdenv.hostPlatform systemdLibs then systemdLibs else libudev-zero;
```
