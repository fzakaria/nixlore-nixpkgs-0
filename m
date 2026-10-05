From: "sg-qwt" <115715554+sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mihomo: add AF_UNIX to RestrictAddressFamilies
Date: Mon, 05 Oct 2026 00:01:57 +0000
Message-ID: <570323.patch.82a07155866c@nixpkgs.nixlore.dev>
In-Reply-To: <570323@nixpkgs.nixlore.dev>
References: <570323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570323/commits/82a07155866c9627dd303af7549c44f7826bc455
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required by mihomo external-controller-unix
---
 nixos/modules/services/networking/mihomo.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/mihomo.nix b/nixos/modules/services/networking/mihomo.nix
index ccafcacb0efc..d46b95942cf8 100644
--- a/nixos/modules/services/networking/mihomo.nix
+++ b/nixos/modules/services/networking/mihomo.nix
@@ -110,7 +110,7 @@ in
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
         RestrictNamespaces = true;
-        RestrictAddressFamilies = "AF_INET AF_INET6";
+        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
         SystemCallArchitectures = "native";
         SystemCallFilter = "@system-service bpf";
         UMask = "0077";
@@ -118,7 +118,7 @@ in
       // lib.optionalAttrs cfg.tunMode {
         PrivateDevices = false;
         PrivateUsers = false;
-        RestrictAddressFamilies = "AF_INET AF_INET6 AF_NETLINK";
+        RestrictAddressFamilies = "AF_INET AF_INET6 AF_NETLINK AF_UNIX";
       };
     };
   };
