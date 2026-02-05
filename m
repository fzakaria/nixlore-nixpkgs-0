From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] nixos/netbird: change relay metricsPort default to 9092
Date: Thu, 05 Feb 2026 18:04:10 +0000
Message-ID: <487367.patch.eb194d92aef2@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/eb194d92aef261873d5f6e5dbb61debce3f5a2d7
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids port clash with signal server which defaults to 9091.
Management=9090, signal=9091, relay=9092.
---
 nixos/modules/services/networking/netbird/relay.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/netbird/relay.nix b/nixos/modules/services/networking/netbird/relay.nix
index a054e71360f3..56a2109d98ca 100644
--- a/nixos/modules/services/networking/netbird/relay.nix
+++ b/nixos/modules/services/networking/netbird/relay.nix
@@ -114,12 +114,8 @@ in
 
     metricsPort = mkOption {
       type = port;
-      default = 9091;
-      description = ''
-        Port for the relay metrics endpoint.
-        Defaults to 9091 to avoid conflict with the management server's
-        metrics port (9090).
-      '';
+      default = 9092;
+      description = "Port for the relay metrics endpoint.";
     };
 
     extraOptions = mkOption {
