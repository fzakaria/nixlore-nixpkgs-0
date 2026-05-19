From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] nixos/minio: gate minio dependency to versions older then 7.0.0
Date: Tue, 19 May 2026 10:46:27 +0000
Message-ID: <521895.patch.ac45f522d1f6@nixpkgs.nixlore.dev>
In-Reply-To: <521895@nixpkgs.nixlore.dev>
References: <521895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521895/commits/ac45f522d1f6804d86e288654a29c983206fbe46
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/incus.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 6770ad20f53f..35a382bcace7 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -44,8 +44,6 @@ let
         libxfs
         lvm2
         lxcfs
-        minio
-        minio-client
         nftables
         qemu-utils
         qemu_kvm
@@ -68,6 +66,10 @@ let
       ++ lib.optionals (lib.versionAtLeast cfg.package.version "6.11.0") [
         lego
       ]
+      ++ lib.optionals (lib.versionOlder cfg.package.version "7.0.0") [
+        minio
+        minio-client
+      ]
       ++ lib.optionals config.security.apparmor.enable [
         apparmor-bin-utils
 
