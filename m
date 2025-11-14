From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/ipa: fix proper hostname handling
Date: Fri, 14 Nov 2025 17:36:25 +0000
Message-ID: <461646.patch.43f5b6eae61a@nixpkgs.nixlore.dev>
In-Reply-To: <461646@nixpkgs.nixlore.dev>
References: <461646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461646/commits/43f5b6eae61a9c01687bdc4fa6017fb9c0a30204
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: psondej <patryk.sondej@grupawp.pl>
---
 nixos/modules/security/ipa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index eded8dd6bcd2..f76feb06c357 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -152,7 +152,7 @@ in
         realm = ${cfg.realm}
         domain = ${cfg.domain}
         server = ${cfg.server}
-        host = ${config.networking.hostName}
+        host = ${cfg.ipaHostname}
         xmlrpc_uri = https://${cfg.server}/ipa/xml
         enable_ra = True
       '';
