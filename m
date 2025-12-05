From: "Alexandre Blazart" <alexandre@blazart.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnscrypt-proxy: add setting resolveLocalQueries
Date: Fri, 05 Dec 2025 22:06:56 +0000
Message-ID: <468239.patch.cded70c4d3f8@nixpkgs.nixlore.dev>
In-Reply-To: <468239@nixpkgs.nixlore.dev>
References: <468239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468239/commits/cded70c4d3f89cf5c98cb39f3ef5eb792cefe591
X-GitHub-Login: trazfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling dnscrypt-proxy has the side effect of setting the nameserver to 127.0.0.1 by default.
To avoid this, we must explicitely set `networking.nameservers = [ ]`.

This PR makes this behaviour configurable using the same setting than `dnsmasq`.

dnscrypt-proxy: apply suggested fixes

Applied suggestion from ferris-qq to keep lib.mkDefault

Co-authored-by: ferris-qq <186204649+ferris-qq@users.noreply.github.com>
---
 nixos/modules/services/networking/dnscrypt-proxy.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnscrypt-proxy.nix b/nixos/modules/services/networking/dnscrypt-proxy.nix
index 5f9acc6d025c..910446abb087 100644
--- a/nixos/modules/services/networking/dnscrypt-proxy.nix
+++ b/nixos/modules/services/networking/dnscrypt-proxy.nix
@@ -79,11 +79,19 @@ in
           '';
       defaultText = lib.literalMD "TOML file generated from {option}`services.dnscrypt-proxy.settings`";
     };
+
+    resolveLocalQueries = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to default {option}`networking.nameservers` to 127.0.0.1; a value set there takes precedence.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
 
-    networking.nameservers = lib.mkDefault [ "127.0.0.1" ];
+    networking.nameservers = lib.mkIf cfg.resolveLocalQueries (lib.mkDefault [ "127.0.0.1" ]);
 
     systemd.services.dnscrypt-proxy = {
       description = "DNSCrypt-proxy client";
