From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: change firewall backend priority
Date: Fri, 08 Aug 2025 19:50:24 +0000
Message-ID: <432083.patch.71eb9cdfbe59@nixpkgs.nixlore.dev>
In-Reply-To: <432083@nixpkgs.nixlore.dev>
References: <432083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432083/commits/71eb9cdfbe59bc8c28e47e7eb3f0271cd3b1d3d1
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvirt/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index cd3d4cef3ab8..7febea6ac8a1 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -357,6 +357,13 @@ stdenv.mkDerivation rec {
       (storage "scsi" true)
       (storage "vstorage" isLinux)
       (storage "zfs" enableZfs)
+
+      (lib.mesonOption "firewall_backend_priority" (
+        lib.concatStringsSep "," [
+          "iptables"
+          "nftables"
+        ]
+      ))
     ];
 
   doCheck = true;
