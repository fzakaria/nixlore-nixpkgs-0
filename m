From: "Frank Vasquez" <frank.vasquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/clevis-luks-askpass: build clevis against the initrd systemd
Date: Sat, 14 Nov 2026 04:00:02 +0000
Message-ID: <587954.patch.df52936badb6@nixpkgs.nixlore.dev>
In-Reply-To: <587954@nixpkgs.nixlore.dev>
References: <587954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587954/commits/df52936badb6fb23aefd87630456001242f807ac
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clevis-luks-askpass embeds the absolute path to systemd-reply-password
at build time, from the systemd it is built against (pkgs.systemd).
Since config.systemd.package applies an extra patch on top of
pkgs.systemd, the initrd only contains the reply helper from a
different store path, so the askpass helper fails with "No such file or
directory" and the installer.clevisLuksAskpass tests time out. Build
the clevis used in the initrd against boot.initrd.systemd.package and
pre-seed it into the installer test's store.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/system/boot/clevis-luks-askpass.nix |  9 ++++++---
 nixos/tests/installer.nix                         | 11 +++++++++++
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/clevis-luks-askpass.nix b/nixos/modules/system/boot/clevis-luks-askpass.nix
index cdc23f3bb9ac..cb5c3faa1679 100644
--- a/nixos/modules/system/boot/clevis-luks-askpass.nix
+++ b/nixos/modules/system/boot/clevis-luks-askpass.nix
@@ -6,6 +6,9 @@
 }:
 let
   cfg = config.boot.initrd.clevisLuksAskpass;
+  systemd = config.boot.initrd.systemd.package;
+  # clevis-luks-askpass embeds the path to systemd-reply-password at build time.
+  clevis = cfg.package.override { inherit systemd; };
 in
 {
   options = {
@@ -44,11 +47,11 @@ in
 
     boot.initrd.systemd = {
       # Install upstream clevis-luks-askpass.path and clevis-luks-askpass.service into the initrd
-      packages = [ cfg.package ];
+      packages = [ clevis ];
 
       storePaths = [
-        cfg.package
-        "${config.systemd.package}/lib/systemd/systemd-reply-password"
+        clevis
+        "${systemd}/lib/systemd/systemd-reply-password"
         "${pkgs.jose}/bin/jose"
         "${pkgs.curl}/bin/curl"
         "${pkgs.cryptsetup}/bin/cryptsetup"
diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 6bc0ea255e52..791fd197a69d 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1051,6 +1051,17 @@ let
       clevisFallbackTest = fallback;
       enableOCR = fallback;
       extraInstallerConfig = {
+        imports = [
+          (
+            { config, ... }:
+            {
+              # The target's initrd uses clevis built against its systemd.
+              system.extraDependencies = [
+                (pkgs.clevis.override { systemd = config.boot.initrd.systemd.package; })
+              ];
+            }
+          )
+        ];
         environment.systemPackages = with pkgs; [ clevis ];
       };
       createPartitions = ''
