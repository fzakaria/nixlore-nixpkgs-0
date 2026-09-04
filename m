From: "mysk1" <lil.toshi.uvu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/slskd: add missing default for domain option
Date: Fri, 04 Sep 2026 23:28:20 +0000
Message-ID: <560035.patch.6bd9f564d354@nixpkgs.nixlore.dev>
In-Reply-To: <560035@nixpkgs.nixlore.dev>
References: <560035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560035/commits/6bd9f564d35496fba1a8bc24da7f635b7f2fae59
X-GitHub-Login: mysk1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The \`domain\` option had no default set despite being typed as
\`nullOr str\`, causing an eval error ('option ... was accessed but
has no value defined') for anyone enabling slskd without setting
\`domain\`
---
 nixos/modules/services/web-apps/slskd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/slskd.nix b/nixos/modules/services/web-apps/slskd.nix
index fda5147e2688..3a82af155d52 100644
--- a/nixos/modules/services/web-apps/slskd.nix
+++ b/nixos/modules/services/web-apps/slskd.nix
@@ -32,6 +32,7 @@ in
 
       domain = mkOption {
         type = types.nullOr types.str;
+        default = null;
         description = ''
           If non-null, enables an nginx reverse proxy virtual host at this FQDN,
           at the path configurated with `services.slskd.web.url_base`.
