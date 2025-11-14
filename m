From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/ipa: migrate ipa/default.conf to rfc42
Date: Fri, 14 Nov 2025 17:36:26 +0000
Message-ID: <461646.patch.059d5feb0a83@nixpkgs.nixlore.dev>
In-Reply-To: <461646@nixpkgs.nixlore.dev>
References: <461646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461646/commits/059d5feb0a8352441f30529c0f83535460a202c5
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ipa.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index f76feb06c357..cd67f9d8516c 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -146,16 +146,19 @@ in
     ];
 
     environment.etc = {
-      "ipa/default.conf".text = ''
-        [global]
-        basedn = ${cfg.basedn}
-        realm = ${cfg.realm}
-        domain = ${cfg.domain}
-        server = ${cfg.server}
-        host = ${cfg.ipaHostname}
-        xmlrpc_uri = https://${cfg.server}/ipa/xml
-        enable_ra = True
-      '';
+      "ipa/default.conf".text = lib.generators.toINI { } {
+        global = {
+          inherit (cfg)
+            basedn
+            realm
+            domain
+            server
+            ;
+          host = cfg.ipaHostname;
+          xmlrpc_uri = "https://${cfg.server}/ipa/xml";
+          enable_ra = "True";
+        };
+      };
 
       "ipa/nssdb".source = nssDb;
 
