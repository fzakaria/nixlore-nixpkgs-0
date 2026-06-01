From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/systemd/initrd: Make /sysroot/run depend on initrd-root-fs.target
Date: Mon, 01 Jun 2026 10:39:13 +0000
Message-ID: <526695.patch.614777f187ea@nixpkgs.nixlore.dev>
In-Reply-To: <526695@nixpkgs.nixlore.dev>
References: <526695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526695/commits/614777f187eacd640bb91a5a694dd233f42b806d
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some services (e.g. Systemd's systemd-volatile-root, although it's not
in NixOS yet) manipulates /sysroot after mounting. Make initrd mounts
under /sysroot Requires and After initrd-root-fs.target so that they
happen after such manipulation is complete.
---
 nixos/modules/system/boot/systemd/initrd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index f242cb8c6a5b..87da33d78642 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -748,6 +748,8 @@ in
           };
           requiredBy = [ "initrd-fs.target" ];
           before = [ "initrd-fs.target" ];
+          requires = [ "initrd-root-fs.target" ];
+          after = [ "initrd-root-fs.target" ];
         }
       ];
 
