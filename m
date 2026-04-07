From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] nixos/networking: use 'or ...' for cfg.{hostName,domain,enableIPv6} reads
Date: Tue, 07 Apr 2026 18:20:04 +0000
Message-ID: <507676.patch.59267b7eceaa@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/59267b7eceaa83e43e1bd31327071783c6ff71ba
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.networking.{hostName,domain,enableIPv6} are defined in
tasks/network-interfaces.nix. Guard the reads in config/networking.nix
so it works without network-interfaces.nix loaded — e.g. for container
profiles that inherit host networking.
---
 nixos/modules/config/networking.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index c71147c4f72a..ffc04ce23d86 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -174,9 +174,11 @@ in
     # hostname and FQDN correctly:
     networking.hosts =
       let
+        hostName = cfg.hostName or config.system.nixos.distroId;
+        domain = cfg.domain or null;
         hostnames = # Note: The FQDN (canonical hostname) has to come first:
-          lib.optional (cfg.hostName != "" && cfg.domain != null) "${cfg.hostName}.${cfg.domain}"
-          ++ lib.optional (cfg.hostName != "") cfg.hostName; # Then the hostname (without the domain)
+          lib.optional (hostName != "" && domain != null) "${hostName}.${domain}"
+          ++ lib.optional (hostName != "") hostName; # Then the hostname (without the domain)
       in
       {
         "127.0.0.2" = hostnames;
@@ -190,7 +192,7 @@ in
         # FQDN so that e.g. "hostname -f" works correctly.
         localhostHosts = pkgs.writeText "localhost-hosts" ''
           127.0.0.1 localhost
-          ${lib.optionalString cfg.enableIPv6 "::1 localhost"}
+          ${lib.optionalString (cfg.enableIPv6 or true) "::1 localhost"}
         '';
         stringHosts =
           let
