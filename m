From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: point various systemd daemons to /etc/static
Date: Wed, 18 Feb 2026 16:32:48 +0000
Message-ID: <491802.c3921837653@nixpkgs.nixlore.dev>
In-Reply-To: <491802@nixpkgs.nixlore.dev>
References: <491802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491802#issuecomment-3921837653
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be tested by applying this patch to a nixpkgs checkout on this branch:

```patch
diff --git i/nixos/modules/module-list.nix w/nixos/modules/module-list.nix
index d18909171a7f..8266b1707b1a 100644
--- i/nixos/modules/module-list.nix
+++ w/nixos/modules/module-list.nix
@@ -2001,4 +2001,5 @@
       ./image/repart.nix
     ];
   }
+  ({pkgs, ... }: { systemd.package = pkgs.systemdTest; })
 ]
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index 5acfb1d9acda..6ce833e79f1f 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -9119,6 +9119,30 @@ with pkgs;
 
   libsysprof-capture = callPackage ../development/tools/profiling/sysprof/capture.nix { };
 
+  systemdTest = systemd.overrideAttrs (finalAttrs: previousAttrs: {
+    patches = [
+      ../os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch
+      ../os-specific/linux/systemd/0002-Don-t-try-to-unmount-nix-or-nix-store.patch
+      ../os-specific/linux/systemd/0003-Fix-NixOS-containers.patch
+      ../os-specific/linux/systemd/0004-Add-some-NixOS-specific-unit-directories.patch
+      ../os-specific/linux/systemd/0005-Get-rid-of-a-useless-message-in-user-sessions.patch
+      # ../os-specific/linux/systemd/0006-hostnamed-localed-timedated-disable-methods-that-cha.patch
+      ../os-specific/linux/systemd/0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
+      ../os-specific/linux/systemd/0008-localectl-use-etc-X11-xkb-for-list-x11.patch
+      ../os-specific/linux/systemd/0009-add-rootprefix-to-lookup-dir-paths.patch
+      ../os-specific/linux/systemd/0010-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch
+      ../os-specific/linux/systemd/0011-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
+      ../os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
+      ../os-specific/linux/systemd/0013-inherit-systemd-environment-when-calling-generators.patch
+      ../os-specific/linux/systemd/0014-core-don-t-taint-on-unmerged-usr.patch
+      ../os-specific/linux/systemd/0015-tpm2_context_init-fix-driver-name-checking.patch
+      ../os-specific/linux/systemd/0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch
+      ../os-specific/linux/systemd/0017-meson.build-do-not-create-systemdstatedir.patch
+      ../os-specific/linux/systemd/0018-meson-Don-t-link-ssh-dropins.patch
+      ../os-specific/linux/systemd/0019-install-unit_file_exists_full-follow-symlinks.patch
+      ../os-specific/linux/systemd/0020-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
+    ];
+  });
   systemd = callPackage ../os-specific/linux/systemd {
     # break some cyclic dependencies
     util-linux = util-linuxMinimal;

```

`nixosTests.systemd` test that `hostnamectl set-hostname` fails.
