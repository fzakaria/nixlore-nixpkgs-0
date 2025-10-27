From: "MultisampledNight" <contact@multisamplednight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/boot: fix some accidental expansion
Date: Mon, 27 Oct 2025 04:16:33 +0000
Message-ID: <456078.patch.9fe05d009a6e@nixpkgs.nixlore.dev>
In-Reply-To: <456078@nixpkgs.nixlore.dev>
References: <456078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456078/commits/9fe05d009a6e44870ed3c60acac8f2e8d1787100
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paths may contain characters that are interpreted specially by bash.
In specific, Atkinson Hyperlegible Next has [wght] in its ttf font name.
Repro config:

```
boot.plymouth = {
  font = "${pkgs.atkinson-hyperlegible-next}/share/fonts/variable/AtkinsonHyperlegibleNext[wght].ttf";
  enable = true;
};
```

[wght] expanded to nothing
(since no replacement of the individual characters
would result in the path existing),
hence the cp failed since it had nothing to copy.

Fix by adding Just More Shell Escaping And Quoting(tm).
---
 nixos/modules/system/boot/plymouth.nix |  4 ++--
 nixos/modules/system/boot/stage-1.nix  | 10 +++++-----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 3636503992c5..e00386f03982 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -83,7 +83,7 @@ let
     fi
   '';
 
-  # 'emergency.serivce' and 'rescue.service' have
+  # 'emergency.service' and 'rescue.service' have
   # 'ExecStartPre=-plymouth quit --wait', but 'plymouth' is not on
   # their 'ExecSearchPath'. We could set 'ExecSearchPath', but it
   # overrides 'DefaultEnvironment=PATH=...', which is trouble for the
@@ -371,7 +371,7 @@ in
 
         # Setup font
         mkdir -p $out/share/fonts
-        cp ${cfg.font} $out/share/fonts
+        cp ${escapeShellArg cfg.font} $out/share/fonts
         mkdir -p $out/etc/fonts
         cat > $out/etc/fonts/fonts.conf <<EOF
         <?xml version="1.0"?>
diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index c87b3ecef4da..be9818d80a46 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -106,13 +106,13 @@ let
         ln -s $out/bin $out/sbin
 
         copy_bin_and_libs () {
-          [ -f "$out/bin/$(basename $1)" ] && rm "$out/bin/$(basename $1)"
-          cp -pdv $1 $out/bin
+          [ -f "$out/bin/$(basename "$1")" ] && rm "$out/bin/$(basename "$1")"
+          cp -pdv "$1" $out/bin
         }
 
         # Copy BusyBox.
         for BIN in ${pkgs.busybox}/{s,}bin/*; do
-          copy_bin_and_libs $BIN
+          copy_bin_and_libs "$BIN"
         done
 
         # Copy some util-linux stuff.
@@ -128,7 +128,7 @@ let
         cp ${lib.getLib udev.kmod}/lib/libkmod.so* $out/lib
         copy_bin_and_libs ${udev}/lib/systemd/systemd-sysctl
         for BIN in ${udev}/lib/udev/*_id; do
-          copy_bin_and_libs $BIN
+          copy_bin_and_libs "$BIN"
         done
         # systemd-udevd is only a symlink to udevadm these days
         ln -sf udevadm $out/bin/systemd-udevd
@@ -156,7 +156,7 @@ let
                 source' = if source == null then dest else source;
               in
               ''
-                mkdir -p $(dirname "$out/secrets/${dest}")
+                mkdir -p "$(dirname "$out/secrets/${dest}")"
                 # Some programs (e.g. ssh) doesn't like secrets to be
                 # symlinks, so we use `cp -L` here to match the
                 # behaviour when secrets are natively supported.
