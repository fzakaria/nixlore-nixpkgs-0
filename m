From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/etc-overlay: Make /sysroot/etc depend on initrd-root-fs.target
Date: Mon, 01 Jun 2026 10:39:14 +0000
Message-ID: <526695.patch.2f3e41740694@nixpkgs.nixlore.dev>
In-Reply-To: <526695@nixpkgs.nixlore.dev>
References: <526695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526695/commits/2f3e41740694f10b7ea84435a4dec83de91be9e1
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some services (e.g. Systemd's systemd-volatile-root, although it's not
in NixOS yet) manipulates /sysroot after mounting. Make initrd mounts
under /sysroot Requires and After initrd-root-fs.target so that they
happen after such manipulation is complete.
---
 nixos/modules/system/etc/etc-activation.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
index c294a3a6d436..986a9b2b0487 100644
--- a/nixos/modules/system/etc/etc-activation.nix
+++ b/nixos/modules/system/etc/etc-activation.nix
@@ -107,12 +107,14 @@
             before = [ "initrd-fs.target" ];
             requires = [
               config.boot.initrd.systemd.services.initrd-find-etc.name
+              "initrd-root-fs.target"
             ]
             ++ lib.optionals config.system.etc.overlay.mutable [
               config.boot.initrd.systemd.services."rw-etc".name
             ];
             after = [
               config.boot.initrd.systemd.services.initrd-find-etc.name
+              "initrd-root-fs.target"
             ]
             ++ lib.optionals config.system.etc.overlay.mutable [
               config.boot.initrd.systemd.services."rw-etc".name
