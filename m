From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/pcscd: add ccid udev rules
Date: Mon, 05 Jan 2026 12:34:53 +0000
Message-ID: <477133.patch.9b0996207a7e@nixpkgs.nixlore.dev>
In-Reply-To: <477133@nixpkgs.nixlore.dev>
References: <477133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477133/commits/9b0996207a7e9e5ad48ea5d03d417e63bdc7095f
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In preparation for pcsclite (>= 2.4.0) upgrade, where the ccid
(>= 1.7.0) udev rules are needed to provide smart card reader access to
the 'pcscd' group.
---
 nixos/modules/services/hardware/pcscd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index 88d6a7296ac6..f7e23df84f01 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -106,6 +106,8 @@ in
 
     services.pcscd.plugins = [ pkgs.ccid ];
 
+    services.udev.packages = [ pkgs.ccid ];
+
     systemd.sockets.pcscd.wantedBy = [ "sockets.target" ];
 
     systemd.services.pcscd = {
