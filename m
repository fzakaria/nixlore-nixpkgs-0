From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] nixos/logind: remove redundant unit
Date: Wed, 11 Feb 2026 13:56:42 +0000
Message-ID: <489419.patch.7eed65b9c80b@nixpkgs.nixlore.dev>
In-Reply-To: <489419@nixpkgs.nixlore.dev>
References: <489419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489419/commits/7eed65b9c80b005feb5fb95ac0dccc549d6e058f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dbus-org.freedesktop.portable1.service is already included in
nixos/modules/system/boot/systemd.nix.
---
 nixos/modules/system/boot/systemd/logind.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
index d0878542514d..22d9195536b3 100644
--- a/nixos/modules/system/boot/systemd/logind.nix
+++ b/nixos/modules/system/boot/systemd/logind.nix
@@ -52,9 +52,6 @@
     ++ lib.optionals config.systemd.package.withMachined [
       "dbus-org.freedesktop.machine1.service"
     ]
-    ++ lib.optionals config.systemd.package.withPortabled [
-      "dbus-org.freedesktop.portable1.service"
-    ]
     ++ [
       "dbus-org.freedesktop.login1.service"
       "user@.service"
