From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zabbix{70,74,80}.agent2: mark as broken
Date: Thu, 05 Nov 2026 14:49:26 +0000
Message-ID: <583646.patch.cd3087ba5549@nixpkgs.nixlore.dev>
In-Reply-To: <583646@nixpkgs.nixlore.dev>
References: <583646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583646/commits/cd3087ba55496fd73c35182db67a68c60b4e97f0
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream ticket: https://support.zabbix.com/browse/ZBX-28323
---
 pkgs/servers/monitoring/zabbix/agent2.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index c6bd5ba7af18..277379ce5729 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchurl,
   autoreconfHook,
@@ -87,6 +88,7 @@ import ./versions.nix (
         bstanderline
       ];
       platforms = lib.platforms.unix;
+      broken = (lib.versions.major version) >= "7" && stdenv.hostPlatform.isDarwin;
     };
   }
 )
