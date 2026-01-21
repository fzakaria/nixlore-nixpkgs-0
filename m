From: "Cassandra Comar" <cass@ndra.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntpd-rs: set default log-level to warn
Date: Wed, 21 Jan 2026 02:08:53 +0000
Message-ID: <482149.patch.a3bd3d8f18ed@nixpkgs.nixlore.dev>
In-Reply-To: <482149@nixpkgs.nixlore.dev>
References: <482149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482149/commits/a3bd3d8f18ed7fef77b43ec29b5eac24802021f1
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see [dev
recommendation](https://discourse.nixos.org/t/why-are-we-using-systemd-timesyncd-by-default/74052/32).

this should reduce the spamminess of the service in the system log while
leaving the option to turn up logging if needed for debugging.
---
 nixos/modules/services/networking/ntp/ntpd-rs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
index 89735696616c..d68b7762805e 100644
--- a/nixos/modules/services/networking/ntp/ntpd-rs.nix
+++ b/nixos/modules/services/networking/ntp/ntpd-rs.nix
@@ -70,6 +70,7 @@ in
 
     services.ntpd-rs.settings = {
       observability = {
+        log-level = lib.mkDefault "warn";
         observation-path = lib.mkDefault "/var/run/ntpd-rs/observe";
       };
       source = lib.mkIf cfg.useNetworkingTimeServers (
