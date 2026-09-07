From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/netfoil: fix systemd socket
Date: Mon, 07 Sep 2026 21:03:05 +0000
Message-ID: <561031.patch.f2ea506bcf11@nixpkgs.nixlore.dev>
In-Reply-To: <561031@nixpkgs.nixlore.dev>
References: <561031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561031/commits/f2ea506bcf11ab3a412c59e91a0a8e62c0d51ea9
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the v0.6.0, the software expected the systemd socket to pass both a
tcp and a udp listener. The package update caused the module to silently
break.

This commit adds a TCP listener on the same IP + port pair as the UDP
listener was registered on up until now, matching the upstream suggested
socket unit.
---
 nixos/modules/services/networking/netfoil.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/netfoil.nix b/nixos/modules/services/networking/netfoil.nix
index df5c5a5e1d6e..d98e2a3eab58 100644
--- a/nixos/modules/services/networking/netfoil.nix
+++ b/nixos/modules/services/networking/netfoil.nix
@@ -254,6 +254,7 @@ in
           wantedBy = [ "sockets.target" ];
           socketConfig = {
             ListenDatagram = "${cfg.listen.ipAddress}:${toString cfg.listen.port}";
+            ListenStream = "${cfg.listen.ipAddress}:${toString cfg.listen.port}";
             Service = "netfoil.service";
           };
         };
