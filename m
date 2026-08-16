From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/libreswan: do not set PATH in ipsec.service
Date: Sun, 16 Aug 2026 21:07:30 +0000
Message-ID: <553440.patch.319bf3d05a51@nixpkgs.nixlore.dev>
In-Reply-To: <553440@nixpkgs.nixlore.dev>
References: <553440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553440/commits/319bf3d05a5192741282313276722dc1e0504354
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the PATH contains a lot of paths pluto fails with
"command too long!"[^1] and does not execute hooks.

[1]: https://github.com/libreswan/libreswan/commit/4ae2d57aba0
---
 nixos/modules/services/networking/libreswan.nix | 9 ---------
 nixos/tests/libreswan-nat.nix                   | 1 +
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/libreswan.nix b/nixos/modules/services/networking/libreswan.nix
index 3db291411509..aaff6678b220 100644
--- a/nixos/modules/services/networking/libreswan.nix
+++ b/nixos/modules/services/networking/libreswan.nix
@@ -157,17 +157,8 @@ in
     // policyFiles;
 
     systemd.services.ipsec = {
-      description = "Internet Key Exchange (IKE) Protocol Daemon for IPsec";
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ configFile ] ++ lib.mapAttrsToList (n: v: v.source) policyFiles;
-      path = with pkgs; [
-        libreswan
-        iproute2
-        procps
-        nssTools
-        iptables
-        net-tools
-      ];
       preStart = lib.optionalString cfg.disableRedirects ''
         # Disable send/receive redirects
         echo 0 | tee /proc/sys/net/ipv4/conf/*/send_redirects
diff --git a/nixos/tests/libreswan-nat.nix b/nixos/tests/libreswan-nat.nix
index a8729f3dab2c..48d1729f408e 100644
--- a/nixos/tests/libreswan-nat.nix
+++ b/nixos/tests/libreswan-nat.nix
@@ -125,6 +125,7 @@ in
         leftid=@server
         leftsubnet=::/0
         leftupdown=${pkgs.writeScript "updown" ''
+          PATH=${pkgs.iproute2}/bin
           # act as NDP proxy for VPN clients
           if test "$PLUTO_VERB" = up-client-v6; then
             ip neigh add proxy "$PLUTO_PEER_CLIENT_NET" dev eth2
