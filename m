From: =?utf-8?q?Mat=C4=9Bj_Kafka?= <6414091+MatejKafka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/iperf3: Also open UDP test port when `openFirewall` is set
Date: Wed, 07 Oct 2026 00:32:56 +0000
Message-ID: <571114.patch.d39fafabb885@nixpkgs.nixlore.dev>
In-Reply-To: <571114@nixpkgs.nixlore.dev>
References: <571114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571114/commits/d39fafabb885ef131e20abc03ff1f48e810d7eca
X-GitHub-Login: MatejKafka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iperf3 listens on the specified port both for TCP and UDP test connections but the `openFirewall` option only opens the TCP port.

Given that both the TCP and UDP ports expose the same capabilities (running network tests) and other packages (e.g., [Caddy](https://github.com/NixOS/nixpkgs/blob/3bfe16d30536361d4fe5ada69b461401c364bf9e/nixos/modules/services/web-servers/caddy/default.nix#L532)) open both ports without having separate options, I think it should be fine to extend the current `openFirewall` option rather than adding a new one.
---
 nixos/modules/services/networking/iperf3.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/iperf3.nix b/nixos/modules/services/networking/iperf3.nix
index 173d3e6d962b..0dc88a7bf5e2 100644
--- a/nixos/modules/services/networking/iperf3.nix
+++ b/nixos/modules/services/networking/iperf3.nix
@@ -14,7 +14,7 @@ let
     port = mkOption {
       type = types.port;
       default = 5201;
-      description = "Server port to listen on for iperf3 client requests.";
+      description = "Server port to listen on for iperf3 client requests (both TCP and UDP).";
     };
     affinity = mkOption {
       type = types.nullOr types.ints.unsigned;
@@ -67,6 +67,7 @@ let
 
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.port ];
+      allowedUDPPorts = [ cfg.port ];
     };
 
     systemd.services.iperf3 = {
