From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/epmd: allow setting multiple listen addresses
Date: Wed, 22 Apr 2026 23:23:48 +0000
Message-ID: <512589.patch.f7dc92a17654@nixpkgs.nixlore.dev>
In-Reply-To: <512589@nixpkgs.nixlore.dev>
References: <512589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512589/commits/f7dc92a17654fafeecb3ed3c88188fa04d7073b6
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some contexts, for example systems with net.ipv6.bindv6only turned
on, it is desirable to set multiple addresses to listen on. The systemd
unit option already allows this, so just expose it on the module.
---
 nixos/modules/services/networking/epmd.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/epmd.nix b/nixos/modules/services/networking/epmd.nix
index d2aceb5a9bb1..08e9400702da 100644
--- a/nixos/modules/services/networking/epmd.nix
+++ b/nixos/modules/services/networking/epmd.nix
@@ -5,6 +5,8 @@
   ...
 }:
 let
+  inherit (lib.types) listOf oneOf str;
+
   cfg = config.services.epmd;
 in
 {
@@ -21,7 +23,10 @@ in
     };
     package = lib.mkPackageOption pkgs "erlang" { };
     listenStream = lib.mkOption {
-      type = lib.types.str;
+      type = oneOf [
+        str
+        (listOf str)
+      ];
       default = "[::]:4369";
       description = ''
         the listenStream used by the systemd socket.
