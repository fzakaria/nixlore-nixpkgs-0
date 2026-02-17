From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/weblate: remove /media serving for CVE-2026-21889
Date: Tue, 17 Feb 2026 04:22:27 +0000
Message-ID: <491275.patch.1a2eb6cfbf9e@nixpkgs.nixlore.dev>
In-Reply-To: <491275@nixpkgs.nixlore.dev>
References: <491275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491275/commits/1a2eb6cfbf9e946404b85fb5a851a45fd848f6ae
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.15.2
---
 nixos/modules/services/web-apps/weblate.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
index ff56b1927db6..9ab21a8b7e52 100644
--- a/nixos/modules/services/web-apps/weblate.nix
+++ b/nixos/modules/services/web-apps/weblate.nix
@@ -247,7 +247,6 @@ in
         locations = {
           "= /favicon.ico".alias = "${finalPackage}/${python.sitePackages}/weblate/static/favicon.ico";
           "/static/".alias = "${finalPackage.static}/";
-          "/media/".alias = "/var/lib/weblate/media/";
           "/".proxyPass = "http://unix:///run/weblate.socket";
         };
       };
