From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/proxychains: fix random chain configuration
Date: Sat, 05 Sep 2026 10:57:54 +0000
Message-ID: <560160.patch.158975b838ff@nixpkgs.nixlore.dev>
In-Reply-To: <560160@nixpkgs.nixlore.dev>
References: <560160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560160/commits/158975b838ffebcd7b3097385a69b938b67635b8
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow random chains with an optional length while rejecting lengths for strict and dynamic chains. Leave chain_len unset when no length is supplied.

Fixes #557400

Assisted-by: Codex (GPT-6 Astra)
---
 nixos/modules/programs/proxychains.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/proxychains.nix b/nixos/modules/programs/proxychains.nix
index f0c1ff977b23..18d694fb3f71 100644
--- a/nixos/modules/programs/proxychains.nix
+++ b/nixos/modules/programs/proxychains.nix
@@ -10,7 +10,7 @@ let
 
   configFile = ''
     ${cfg.chain.type}_chain
-    ${lib.optionalString (cfg.chain.type == "random") "chain_len = ${toString cfg.chain.length}"}
+    ${lib.optionalString (cfg.chain.length != null) "chain_len = ${toString cfg.chain.length}"}
     ${lib.optionalString cfg.proxyDNS "proxy_dns"}
     ${lib.optionalString cfg.quietMode "quiet_mode"}
     remote_dns_subnet ${toString cfg.remoteDNSSubnet}
@@ -163,7 +163,7 @@ in
   config = lib.mkIf cfg.enable {
 
     assertions = lib.singleton {
-      assertion = cfg.chain.type != "random" && cfg.chain.length == null;
+      assertion = cfg.chain.type == "random" || cfg.chain.length == null;
       message = ''
         Option `programs.proxychains.chain.length`
         only makes sense with `programs.proxychains.chain.type` = "random".
